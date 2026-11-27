package ferrefix.ordenes.service;

import ferrefix.ordenes.dto.WebpayDtos.*;
import ferrefix.ordenes.model.*;
import ferrefix.ordenes.repository.*;
import java.time.Instant;
import java.util.Optional;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class PagoWebpayStockTest {
    private final WebpayClient webpay = mock(WebpayClient.class);
    private final PagoWebpayRepository pagos = mock(PagoWebpayRepository.class);
    private final PedidoRepository pedidos = mock(PedidoRepository.class);
    private final CarritoRepository carritos = mock(CarritoRepository.class);
    private final InventarioService inventario = mock(InventarioService.class);
    private final PagoWebpayService servicio = new PagoWebpayService(webpay, pagos, pedidos, carritos, "https://example.com/retorno", inventario);

    private PagoWebpay pago(String estado) {
        return new PagoWebpay("p1", "buy1", "token", "p1", 1000, estado,
                null, null, null, null, null, null, Instant.now(), Instant.now());
    }

    @Test void pagoAutorizadoProgramaUnSoloDescuentoAunqueSeRepitaElRetorno() {
        when(pagos.porTokenBloqueando("token")).thenReturn(Optional.of(pago("INICIADO")), Optional.of(pago("AUTORIZADO")));
        when(webpay.confirmar("token")).thenReturn(new ResultadoTransaccion(null, 1000, "AUTHORIZED", "buy1", "p1",
                null, null, null, "123", "VD", 0, 0));
        var pedido = mock(Pedido.class);
        when(pedidos.buscar("p1")).thenReturn(pedido);
        when(pedidos.propietario("p1")).thenReturn(Optional.of("usuario:u1"));
        assertEquals("pagado", servicio.procesarRetorno("token", null, null).estado());
        assertEquals("pagado", servicio.procesarRetorno("token", null, null).estado());
        verify(inventario, times(1)).programar(pedido);
        verify(webpay, times(1)).confirmar("token");
    }

    @Test void pagoAbortadoNoDescuentaStock() {
        when(pagos.porTokenBloqueando("token")).thenReturn(Optional.of(pago("INICIADO")));
        assertEquals("anulado", servicio.procesarRetorno(null, "token", null).estado());
        verifyNoInteractions(inventario, webpay);
    }

    @Test void pagoRechazadoNoDescuentaStock() {
        when(pagos.porTokenBloqueando("token")).thenReturn(Optional.of(pago("INICIADO")));
        when(webpay.confirmar("token")).thenReturn(new ResultadoTransaccion(null, 1000, "FAILED", "buy1", "p1",
                null, null, null, null, null, -1, 0));
        assertEquals("rechazado", servicio.procesarRetorno("token", null, null).estado());
        verifyNoInteractions(inventario);
    }
}
