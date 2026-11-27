package ferrefix.catalogo.service;

import ferrefix.catalogo.dto.DescuentoStock;
import java.util.TreeMap;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class InventarioService {
    private final JdbcTemplate jdbc;

    public InventarioService(JdbcTemplate jdbc) { this.jdbc = jdbc; }

    @Transactional
    public void descontar(String idPedido, DescuentoStock solicitud) {
        var items = new TreeMap<String, Integer>();
        for (var item : solicitud.items()) {
            if (items.put(item.idProducto(), item.cantidad()) != null)
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "No repitas productos.");
        }
        // Una fila por pedido serializa los reintentos, incluso desde dos instancias.
        jdbc.update("INSERT INTO inventario_pedidos (id_pedido, aplicado) VALUES (?, false) ON DUPLICATE KEY UPDATE id_pedido = id_pedido", idPedido);
        boolean aplicado = Boolean.TRUE.equals(jdbc.queryForObject(
                "SELECT aplicado FROM inventario_pedidos WHERE id_pedido = ? FOR UPDATE", Boolean.class, idPedido));
        if (aplicado) {
            var anteriores = new TreeMap<String, Integer>();
            jdbc.query("SELECT id_producto, cantidad FROM inventario_pedido_items WHERE id_pedido = ?",
                    (org.springframework.jdbc.core.RowCallbackHandler) rs -> anteriores.put(rs.getString(1), rs.getInt(2)), idPedido);
            if (!anteriores.equals(items))
                throw new ResponseStatusException(HttpStatus.CONFLICT, "El pedido ya tiene otro movimiento de inventario.");
            return;
        }
        // Orden estable de bloqueos. La transaccion revierte todo si falta un producto.
        for (var item : items.entrySet()) {
            int filas = jdbc.update("UPDATE productos SET stock = stock - ?, version = version + 1 WHERE id_producto = ? AND activo = true AND stock >= ?",
                    item.getValue(), item.getKey(), item.getValue());
            if (filas != 1)
                throw new ResponseStatusException(HttpStatus.CONFLICT, "Stock insuficiente para el producto " + item.getKey());
            jdbc.update("INSERT INTO inventario_pedido_items (id_pedido, id_producto, cantidad) VALUES (?, ?, ?)",
                    idPedido, item.getKey(), item.getValue());
        }
        jdbc.update("UPDATE inventario_pedidos SET aplicado = true WHERE id_pedido = ?", idPedido);
    }
}
