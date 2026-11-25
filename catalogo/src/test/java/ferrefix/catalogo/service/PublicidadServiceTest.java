package ferrefix.catalogo.service;

import ferrefix.catalogo.dto.PublicidadRequest;
import ferrefix.catalogo.model.Oferta;
import ferrefix.catalogo.model.Publicidad;
import ferrefix.catalogo.repository.OfertaRepository;
import ferrefix.catalogo.repository.PublicidadRepository;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Test;
import org.springframework.web.server.ResponseStatusException;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class PublicidadServiceTest {
    private final PublicidadRepository publicidades = mock(PublicidadRepository.class);
    private final OfertaRepository ofertas = mock(OfertaRepository.class);
    private final PublicidadService servicio = new PublicidadService(publicidades, ofertas);
    private final PublicidadRequest datos = new PublicidadRequest("  Ofertas de herramientas  ", "Para tu taller",
            "/catalogo", "cartel", 60, 24, false, 3);

    @Test void desactivarConservaLasTarjetasGuardadas() {
        var publicidad = new Publicidad();
        publicidad.setId("maderas");
        publicidad.setActivo(true);
        var tarjeta = new Oferta();
        tarjeta.setPublicidadId("maderas");
        tarjeta.setIndice(0);
        when(publicidades.findById("maderas")).thenReturn(Optional.of(publicidad));
        when(publicidades.save(any())).thenAnswer(invocacion -> invocacion.getArgument(0));
        when(ofertas.findByPublicidadIdOrderByIndice("maderas")).thenReturn(List.of(tarjeta));
        var resultado = servicio.actualizar("maderas", datos);
        assertFalse(resultado.activo());
        assertEquals("Ofertas de herramientas", resultado.titulo());
        assertEquals(List.of(tarjeta), resultado.ofertas());
        verify(ofertas).findByPublicidadIdOrderByIndice("maderas");
        verifyNoMoreInteractions(ofertas);
    }

    @Test void crearAsignaUnIdNuevoSinReemplazarLosBloquesOriginales() {
        when(publicidades.save(any())).thenAnswer(invocacion -> invocacion.getArgument(0));
        var resultado = servicio.crear(datos);
        assertNotNull(java.util.UUID.fromString(resultado.id()));
        assertFalse(resultado.activo());
        assertTrue(resultado.ofertas().isEmpty());
        verifyNoInteractions(ofertas);
    }

    @Test void actualizarUnIdInexistenteNoCreaUnaPublicidadAccidentalmente() {
        when(publicidades.findById("inexistente")).thenReturn(Optional.empty());
        var error = assertThrows(ResponseStatusException.class, () -> servicio.actualizar("inexistente", datos));
        assertEquals(404, error.getStatusCode().value());
        verify(publicidades, never()).save(any());
    }

    @Test void listarOrdenaLosBloquesYAsociaSusTarjetasSinMezclarlas() {
        var primera = new Publicidad(); primera.setId("seguridad"); primera.setOrden(0);
        var segunda = new Publicidad(); segunda.setId("maderas"); segunda.setOrden(1);
        var tarjeta = new Oferta(); tarjeta.setPublicidadId("maderas"); tarjeta.setIndice(0);
        when(publicidades.findAll()).thenReturn(List.of(segunda, primera));
        when(ofertas.findAll()).thenReturn(List.of(tarjeta));
        var resultado = servicio.listar();
        assertEquals(List.of("seguridad", "maderas"), resultado.stream().map(p -> p.id()).toList());
        assertTrue(resultado.get(0).ofertas().isEmpty());
        assertEquals(List.of(tarjeta), resultado.get(1).ofertas());
    }
}
