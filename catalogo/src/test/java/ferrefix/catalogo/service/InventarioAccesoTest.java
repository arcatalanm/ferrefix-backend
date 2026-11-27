package ferrefix.catalogo.service;

import ferrefix.catalogo.controller.InventarioController;
import ferrefix.catalogo.dto.DescuentoStock;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.web.server.ResponseStatusException;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class InventarioAccesoTest {
    private final InventarioService inventario = mock(InventarioService.class);
    private final DescuentoStock solicitud = new DescuentoStock(List.of(new DescuentoStock.Item("p1", 1)));

    @Test void sinTokenConfiguradoNoSePuedeDescontarNiConTokenVacio() {
        var controller = new InventarioController(inventario, "");
        assertEquals(403, assertThrows(ResponseStatusException.class,
                () -> controller.descontar(UUID.randomUUID(), "", solicitud)).getStatusCode().value());
        verifyNoInteractions(inventario);
    }

    @Test void tokenIncorrectoNoDescuentaYTokenCorrectoSi() {
        String token = "12345678901234567890123456789012";
        var controller = new InventarioController(inventario, token);
        var id = UUID.randomUUID();
        assertThrows(ResponseStatusException.class, () -> controller.descontar(id, "incorrecto", solicitud));
        verifyNoInteractions(inventario);
        controller.descontar(id, token, solicitud);
        verify(inventario).descontar(id.toString(), solicitud);
    }
}
