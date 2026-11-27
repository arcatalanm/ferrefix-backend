package ferrefix.ordenes.service;

import ferrefix.ordenes.model.Pedido;
import ferrefix.ordenes.repository.PedidoRepository;
import java.sql.Timestamp;
import java.util.List;
import org.junit.jupiter.api.Test;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.support.SimpleTransactionStatus;
import static org.mockito.Mockito.*;
import static org.mockito.ArgumentMatchers.*;

class InventarioServiceTest {
    private final JdbcTemplate jdbc = mock(JdbcTemplate.class);
    private final CatalogoClient catalogo = mock(CatalogoClient.class);
    private final PedidoRepository pedidos = mock(PedidoRepository.class);
    private final ApplicationEventPublisher eventos = mock(ApplicationEventPublisher.class);
    private final PlatformTransactionManager gestor = mock(PlatformTransactionManager.class);
    private final InventarioService servicio = new InventarioService(jdbc, catalogo, pedidos, eventos, gestor);

    @Test void falloDeRedPermaneceEnColaYReintentoMarcaSincronizado() {
        when(gestor.getTransaction(any())).thenReturn(new SimpleTransactionStatus());
        when(jdbc.queryForList(contains("FOR UPDATE"), eq(Integer.class), eq("p1"))).thenReturn(List.of(0), List.of(1));
        var pedido = mock(Pedido.class);
        when(pedidos.buscar("p1")).thenReturn(pedido);
        doThrow(new RuntimeException("timeout")).doNothing().when(catalogo).descontarStock(pedido);
        servicio.sincronizar("p1");
        verify(jdbc, never()).update(startsWith("UPDATE inventario_pendiente SET sincronizado"), eq("p1"));
        verify(jdbc).update(startsWith("UPDATE inventario_pendiente SET intentos"), eq(1), anyString(), any(Timestamp.class), eq("p1"));
        servicio.sincronizar("p1");
        verify(jdbc).update(startsWith("UPDATE inventario_pendiente SET sincronizado"), eq("p1"));
        verify(catalogo, times(2)).descontarStock(pedido);
        verify(gestor, times(2)).commit(any());
    }

    @Test void unPedidoYaSincronizadoNoSeReenviaAlCatalogo() {
        when(gestor.getTransaction(any())).thenReturn(new SimpleTransactionStatus());
        when(jdbc.queryForList(contains("FOR UPDATE"), eq(Integer.class), eq("p1"))).thenReturn(List.of());
        servicio.sincronizar("p1");
        verifyNoInteractions(catalogo, pedidos);
    }

    @Test void colaYEventoSeCreanParaElPedido() {
        var pedido = mock(Pedido.class);
        when(pedido.idOrden()).thenReturn("p1");
        servicio.programar(pedido);
        verify(jdbc).update(startsWith("INSERT INTO inventario_pendiente"), eq("p1"), any(Timestamp.class));
        verify(eventos).publishEvent(new InventarioService.Pendiente("p1"));
        verifyNoInteractions(catalogo);
    }
}
