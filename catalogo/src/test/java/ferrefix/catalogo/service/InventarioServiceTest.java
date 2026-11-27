package ferrefix.catalogo.service;

import ferrefix.catalogo.dto.DescuentoStock;
import java.util.List;
import org.junit.jupiter.api.Test;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowCallbackHandler;
import org.springframework.web.server.ResponseStatusException;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;
import static org.mockito.ArgumentMatchers.*;

class InventarioServiceTest {
    private final JdbcTemplate jdbc = mock(JdbcTemplate.class);
    private final InventarioService servicio = new InventarioService(jdbc);
    private DescuentoStock solicitud() { return new DescuentoStock(List.of(new DescuentoStock.Item("p1", 2))); }

    @Test void descuentaConCondicionDeStockYRegistraElPedidoEnLaMismaTransaccion() {
        when(jdbc.queryForObject(anyString(), eq(Boolean.class), eq("orden"))).thenReturn(false);
        when(jdbc.update(startsWith("UPDATE productos"), eq(2), eq("p1"), eq(2))).thenReturn(1);
        servicio.descontar("orden", solicitud());
        verify(jdbc).update("UPDATE productos SET stock = stock - ?, version = version + 1 WHERE id_producto = ? AND activo = true AND stock >= ?", 2, "p1", 2);
        verify(jdbc).update("UPDATE inventario_pedidos SET aplicado = true WHERE id_pedido = ?", "orden");
    }

    @Test void sinStockRechazaLaOperacionSinMarcarElPedidoComoAplicado() {
        when(jdbc.queryForObject(anyString(), eq(Boolean.class), eq("orden"))).thenReturn(false);
        var error = assertThrows(ResponseStatusException.class, () -> servicio.descontar("orden", solicitud()));
        assertEquals(409, error.getStatusCode().value());
        verify(jdbc, never()).update(startsWith("UPDATE inventario_pedidos"), any(Object[].class));
    }

    @Test void reintentoConLosMismosItemsNoVuelveADescontar() throws Exception {
        when(jdbc.queryForObject(anyString(), eq(Boolean.class), eq("orden"))).thenReturn(true);
        doAnswer(invocacion -> {
            var fila = mock(java.sql.ResultSet.class);
            when(fila.getString(1)).thenReturn("p1");
            when(fila.getInt(2)).thenReturn(2);
            ((RowCallbackHandler) invocacion.getArgument(1)).processRow(fila);
            return null;
        }).when(jdbc).query(anyString(), any(RowCallbackHandler.class), eq("orden"));
        servicio.descontar("orden", solicitud());
        verify(jdbc, never()).update(startsWith("UPDATE productos"), any(Object[].class));
    }

    @Test void reintentoConOtrosItemsEsRechazado() {
        when(jdbc.queryForObject(anyString(), eq(Boolean.class), eq("orden"))).thenReturn(true);
        assertEquals(409, assertThrows(ResponseStatusException.class,
                () -> servicio.descontar("orden", solicitud())).getStatusCode().value());
    }
}
