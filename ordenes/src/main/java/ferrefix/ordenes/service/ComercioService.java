package ferrefix.ordenes.service;

import ferrefix.ordenes.model.*;
import ferrefix.ordenes.repository.CarritoRepository;
import ferrefix.ordenes.repository.PedidoRepository;
import ferrefix.ordenes.dto.ComercioDtos.CrearPedido;
import ferrefix.ordenes.dto.PerfilUsuario;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.*;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service @Transactional
public class ComercioService {
    private static final String ESTADO_PENDIENTE_PAGO = "Pendiente de pago";
    private static final String METODO_TRANSFERENCIA = "Transferencia Bancaria";
    private final CarritoRepository carritos;
    private final PedidoRepository pedidos;
    private final CatalogoClient catalogo;
    private final InventarioService inventario;

    public ComercioService(CarritoRepository carritos, PedidoRepository pedidos, CatalogoClient catalogo, InventarioService inventario) {
        this.carritos = carritos;
        this.pedidos = pedidos;
        this.catalogo = catalogo;
        this.inventario = inventario;
    }

    public List<ItemCarrito> cargarCarrito(String propietario, String invitado) {
        var claves = new TreeSet<String>(); claves.add(propietario);
        if (invitado != null) claves.add(invitado);
        claves.forEach(carritos::bloquear);
        if (invitado != null && !invitado.equals(propietario)) {
            var pendientes = carritos.cantidades(invitado);
            if (!pendientes.isEmpty()) {
                var actuales = carritos.cantidades(propietario);
                pendientes.forEach((id, cantidad) -> actuales.merge(id, cantidad, (a,b) -> Math.min(999, a+b)));
                if (actuales.size() > 100) throw error(HttpStatus.CONFLICT, "El carrito admite hasta 100 productos distintos.");
                actuales.forEach((id, cantidad) -> carritos.guardarCantidad(propietario, id, cantidad));
                carritos.vaciar(invitado);
            }
        }
        return vistaCarrito(propietario);
    }

    private List<ItemCarrito> vistaCarrito(String propietario) {
        var result = new ArrayList<ItemCarrito>();
        carritos.cantidades(propietario).forEach((id, cantidad) -> {
            var p = catalogo.buscar(id);
            result.add(p == null ? new ItemCarrito(id, "Producto no disponible", "", "", BigDecimal.ZERO, 0,
                    "", "unidad", "", cantidad, false) : new ItemCarrito(id, p.nombre(), p.marca(), p.categoria(),
                    p.precioVenta(), p.stock(), p.imagen(), p.unidadVenta(), p.contenidoPresentacion(), cantidad, true));
        });
        return result;
    }

    public List<ItemCarrito> modificarCarrito(String propietario, String id, int cantidad, boolean sumar) {
        carritos.bloquear(propietario);
        var actuales = carritos.cantidades(propietario);
        if (!actuales.containsKey(id) && actuales.size() >= 100) throw error(HttpStatus.CONFLICT, "El carrito admite hasta 100 productos distintos.");
        int nueva = sumar ? actuales.getOrDefault(id, 0) + cantidad : cantidad;
        var p = catalogo.buscar(id);
        if (p == null || nueva > p.stock() || nueva > 999) throw error(HttpStatus.CONFLICT, "No hay stock suficiente para esa cantidad.");
        carritos.guardarCantidad(propietario, id, nueva);
        return vistaCarrito(propietario);
    }

    public List<ItemCarrito> quitarCarrito(String propietario, String id) {
        carritos.bloquear(propietario);
        if (id == null) carritos.vaciar(propietario);
        else carritos.eliminar(propietario, id);
        return vistaCarrito(propietario);
    }

    public Pedido crearPedido(String propietario, PerfilUsuario perfil, CrearPedido datos) {
        if (perfil == null) throw error(HttpStatus.UNAUTHORIZED, "Inicia sesión antes de comprar.");
        carritos.bloquear(propietario);
        String id = datos.idSolicitud().toString();
        var previo = pedidos.propietario(id);
        if (previo.isPresent()) {
            if (!previo.get().equals(propietario)) throw error(HttpStatus.CONFLICT, "Identificador de solicitud no válido.");
            return pedidos.buscar(id);
        }
        Map<String,Integer> solicitados = new TreeMap<>();
        for (var item : datos.items()) {
            if (solicitados.put(item.idProducto(), item.cantidad()) != null) throw error(HttpStatus.BAD_REQUEST, "No repitas productos en el pedido.");
        }
        if (!carritos.cantidades(propietario).equals(solicitados)) throw error(HttpStatus.CONFLICT, "El carrito cambió. Actualízalo antes de confirmar.");
        if (perfil.rut() != null && !perfil.rut().isBlank()) validarRut(perfil.rut());
        var items = new ArrayList<ItemPedido>();
        for (var item : datos.items()) {
            var p = catalogo.buscar(item.idProducto());
            if (p == null || item.cantidad() > p.stock()) throw error(HttpStatus.CONFLICT, "Un producto ya no tiene stock suficiente. Revisa tu carrito.");
            items.add(new ItemPedido(p.idProducto(), p.nombre(), item.cantidad(), p.precioVenta()));
        }
        BigDecimal subtotal = items.stream().map(i -> i.precioUnitario().multiply(BigDecimal.valueOf(i.cantidad())))
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        BigDecimal despacho = datos.metodoEntrega().equals("retiro") || subtotal.compareTo(BigDecimal.valueOf(50000)) > 0
                ? BigDecimal.ZERO : BigDecimal.valueOf(3990);
        var c = datos.cliente();
        Instant fecha = Instant.now();
        var cliente = new ClientePedido(perfil.nombreCompleto(), limpiar(perfil.rut()).replace(".", "").toUpperCase(),
                limpiar(perfil.email()), limpiar(perfil.telefono()), c.direccion().strip(), c.region().strip(), c.comuna().strip());
        var pedido = new Pedido(id, perfil.idUsuario(), fecha, cliente, items,
                subtotal, despacho, subtotal.add(despacho), ESTADO_PENDIENTE_PAGO, datos.metodoPago(), datos.metodoEntrega(), datos.indicaciones());
        pedidos.guardar(propietario, pedido);
        // Con Webpay el carrito se vacía recién cuando el pago es autorizado (PagoWebpayService).
        if (METODO_TRANSFERENCIA.equals(datos.metodoPago())) {
            inventario.programar(pedido);
            carritos.vaciar(propietario);
        }
        return pedidos.buscar(id);
    }

    @Transactional(readOnly = true)
    public List<Pedido> listarPedidos(PerfilUsuario perfil) {
        return perfil.administrador() ? pedidos.listarTodos() : pedidos.listarPorUsuario(perfil.idUsuario());
    }

    private void validarRut(String valor) {
        String rut = valor.replace(".", "").toUpperCase();
        if (!rut.matches("[1-9][0-9]{6,7}-[0-9K]")) throw error(HttpStatus.BAD_REQUEST, "El RUT no es válido.");
        String cuerpo = rut.substring(0, rut.length()-2);
        int suma=0, factor=2;
        for (int i=cuerpo.length()-1; i>=0; i--) { suma += (cuerpo.charAt(i)-'0')*factor; factor=factor==7?2:factor+1; }
        int resto=11-suma%11;
        String dv=resto==11?"0":resto==10?"K":String.valueOf(resto);
        if (!rut.endsWith("-"+dv)) throw error(HttpStatus.BAD_REQUEST, "El RUT no es válido.");
    }

    private String limpiar(String valor) { return valor == null ? "" : valor.strip(); }

    @Transactional(readOnly = true)
    public Pedido obtenerPedido(String id, String propietario, PerfilUsuario perfil) {
        var duenio = pedidos.propietario(id)
                .orElseThrow(() -> error(HttpStatus.NOT_FOUND, "Pedido no encontrado."));
        boolean admin = perfil != null && perfil.administrador();
        if (!admin && !duenio.equals(propietario)) throw error(HttpStatus.NOT_FOUND, "Pedido no encontrado.");
        return pedidos.buscar(id);
    }

    private ResponseStatusException error(HttpStatus status, String mensaje) { return new ResponseStatusException(status, mensaje); }
}
