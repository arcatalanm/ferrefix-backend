package ferrefix.catalogo.service;

import ferrefix.catalogo.dto.OfertaRequest;
import ferrefix.catalogo.model.OfertaId;
import ferrefix.catalogo.repository.OfertaRepository;
import ferrefix.catalogo.repository.PublicidadRepository;
import org.junit.jupiter.api.Test;
import org.springframework.web.server.ResponseStatusException;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class OfertaServiceTest {
    private final OfertaRepository ofertas = mock(OfertaRepository.class);
    private final PublicidadRepository publicidades = mock(PublicidadRepository.class);
    private final ImagenService imagenes = mock(ImagenService.class);
    private final OfertaService servicio = new OfertaService(ofertas, imagenes, publicidades);
    private final OfertaRequest datos = new OfertaRequest("/media/productos/oferta.png", "/producto/1", "Taladro");

    @Test void guardarVinculaLaTarjetaSoloConLaPublicidadSeleccionada() {
        when(publicidades.existsById("seguridad")).thenReturn(true);
        when(ofertas.save(any())).thenAnswer(invocacion -> invocacion.getArgument(0));
        var resultado = servicio.guardar(2, "seguridad", datos);
        assertEquals("seguridad", resultado.getPublicidadId());
        assertEquals(2, resultado.getIndice());
        verify(imagenes).validarReferencia(datos.imagen());
    }

    @Test void unaPublicidadInexistenteNoRecibeTarjetas() {
        var error = assertThrows(ResponseStatusException.class, () -> servicio.guardar(0, "inexistente", datos));
        assertEquals(404, error.getStatusCode().value());
        verifyNoInteractions(ofertas, imagenes);
    }

    @Test void eliminarUnaPosicionNoBorraLaMismaPosicionEnOtrosBloques() {
        servicio.eliminar(0, "seguridad");
        verify(ofertas).deleteById(new OfertaId(0, "seguridad"));
        verifyNoMoreInteractions(ofertas);
        assertNotEquals(new OfertaId(0, "seguridad"), new OfertaId(0, "maderas"));
    }
}
