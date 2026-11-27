package ferrefix.ordenes.service;

import ferrefix.ordenes.dto.ComercioDtos.*;
import ferrefix.ordenes.dto.PerfilUsuario;
import ferrefix.ordenes.model.Pedido;
import ferrefix.ordenes.repository.CarritoRepository;
import ferrefix.ordenes.repository.PedidoRepository;
import jakarta.validation.Validation;
import java.math.BigDecimal;
import java.util.*;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class ComercioServiceTest {
    private final CarritoPrueba carrito = new CarritoPrueba();
    private final PedidosPrueba pedidos = new PedidosPrueba();
    private final CatalogoPrueba catalogo = new CatalogoPrueba();
    private final InventarioService inventario = mock(InventarioService.class);
    private final ComercioService comercio = new ComercioService(carrito, pedidos, catalogo, inventario);
    private static final String PROPIETARIO = "usuario:u1";

    private PerfilUsuario perfil() {
        return new PerfilUsuario("u1", "Pedro", "Luis", "González", "Soto", "pedro@example.com", "cliente",
                "12.345.678-5", "+56 9 1234 5678");
    }

    private CrearPedido solicitud(Cliente entrega) {
        return new CrearPedido(UUID.fromString("b0b156d1-2a97-4b36-931c-575603a41294"), entrega,
                List.of(new ItemSolicitud("p1", 2)), "despacho", "Transferencia Bancaria", "");
    }

    private Cliente entrega() {
        return new Cliente(null, null, null, null, "Calle Nueva 123", "Región Metropolitana", "Providencia");
    }

    @Test void compraSinDireccionEnElPerfilUsaLaEntregaDelPedido() {
        var pedido = comercio.crearPedido(PROPIETARIO, perfil(), solicitud(entrega()));
        assertEquals("Pedro Luis González Soto", pedido.cliente().nombre());
        assertEquals("12345678-5", pedido.cliente().rut());
        assertEquals("pedro@example.com", pedido.cliente().email());
        assertEquals("+56 9 1234 5678", pedido.cliente().telefono());
        assertEquals("Calle Nueva 123", pedido.cliente().direccion());
        assertEquals("Providencia", pedido.cliente().comuna());
        assertEquals("Región Metropolitana", pedido.cliente().region());
        assertEquals("u1", pedido.idUsuario());
        assertEquals(new BigDecimal("5990"), pedido.total());
        assertTrue(carrito.vaciado);
        verify(inventario).programar(pedido);
    }

    @Test void ignoraDatosPersonalesDelCuerpoYConservaLaIdentidadAutenticada() {
        var cuerpo = new Cliente("Otra Persona", "11.111.111-1", "otra@example.com", "999999999",
                "Calle Nueva 123", "Región Metropolitana", "Providencia");
        var pedido = comercio.crearPedido(PROPIETARIO, perfil(), solicitud(cuerpo));
        assertEquals("Pedro Luis González Soto", pedido.cliente().nombre());
        assertEquals("pedro@example.com", pedido.cliente().email());
        assertEquals("12345678-5", pedido.cliente().rut());
    }

    @Test void permiteUnaCuentaExistenteSinTelefonoNiRutSinSolicitarCompletarElPerfil() {
        var usuario = new PerfilUsuario("u1", "Cliente", null, null, null, "cliente@example.com", "cliente",
                null, null);
        var pedido = comercio.crearPedido(PROPIETARIO, usuario, solicitud(entrega()));
        assertEquals("Cliente", pedido.cliente().nombre());
        assertEquals("cliente@example.com", pedido.cliente().email());
        assertEquals("", pedido.cliente().rut());
        assertEquals("", pedido.cliente().telefono());
    }

    @Test void requiereSesionParaRegistrarElPedido() {
        var error = assertThrows(ResponseStatusException.class,
                () -> comercio.crearPedido(PROPIETARIO, null, solicitud(entrega())));
        assertEquals(HttpStatus.UNAUTHORIZED, error.getStatusCode());
        assertNull(pedidos.guardado);
    }

    @Test void reintentarLaMismaSolicitudDevuelveElMismoPedido() {
        var datos = solicitud(entrega());
        var primero = comercio.crearPedido(PROPIETARIO, perfil(), datos);
        var segundo = comercio.crearPedido(PROPIETARIO, perfil(), datos);
        assertSame(primero, segundo);
        assertEquals(1, pedidos.escrituras);
        verify(inventario, times(1)).programar(primero);
    }

    @Test void validaSoloLaEntregaComoDatosObligatoriosDelCliente() {
        try (var factory = Validation.buildDefaultValidatorFactory()) {
            var validator = factory.getValidator();
            assertTrue(validator.validate(solicitud(entrega())).isEmpty());
            var invalida = new Cliente(null, null, null, null, "", "", "");
            var errores = validator.validate(solicitud(invalida));
            assertEquals(Set.of("cliente.direccion", "cliente.region", "cliente.comuna"),
                    errores.stream().map(e -> e.getPropertyPath().toString()).collect(java.util.stream.Collectors.toSet()));
        }
    }

    @Test void pedidoWebpaySinPagoNoProgramaDescuento() {
        var datos = solicitud(entrega());
        var webpay = new CrearPedido(datos.idSolicitud(), datos.cliente(), datos.items(),
                datos.metodoEntrega(), "Tarjeta de Crédito", datos.indicaciones());
        comercio.crearPedido(PROPIETARIO, perfil(), webpay);
        verifyNoInteractions(inventario);
        assertFalse(carrito.vaciado);
    }

    private static class CarritoPrueba extends CarritoRepository {
        boolean vaciado;
        CarritoPrueba() { super(null); }
        @Override public void bloquear(String propietario) {}
        @Override public Map<String, Integer> cantidades(String propietario) { return vaciado ? Map.of() : Map.of("p1", 2); }
        @Override public void vaciar(String propietario) { vaciado = true; }
    }

    private static class PedidosPrueba extends PedidoRepository {
        Pedido guardado;
        int escrituras;
        PedidosPrueba() { super(null); }
        @Override public Optional<String> propietario(String id) { return guardado == null ? Optional.empty() : Optional.of(PROPIETARIO); }
        @Override public void guardar(String propietario, Pedido pedido) { guardado = pedido; escrituras++; }
        @Override public Pedido buscar(String id) { return guardado; }
    }

    private static class CatalogoPrueba extends CatalogoClient {
        CatalogoPrueba() { super("http://localhost"); }
        @Override public Producto buscar(String id) {
            return new Producto(id, "Taladro", "Bosch", "Herramientas", new BigDecimal("1000"),
                    10, "/media/productos/taladro.png", "unidad", "1 unidad");
        }
    }
}
