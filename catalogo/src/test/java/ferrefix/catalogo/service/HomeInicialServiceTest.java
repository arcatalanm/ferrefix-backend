package ferrefix.catalogo.service;

import ferrefix.catalogo.dto.PublicidadResponse;
import ferrefix.catalogo.model.Oferta;
import ferrefix.catalogo.model.Publicidad;
import ferrefix.catalogo.repository.OfertaRepository;
import ferrefix.catalogo.repository.PublicidadRepository;
import jakarta.persistence.EntityManager;
import jakarta.validation.Validation;
import jakarta.validation.ValidatorFactory;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Instant;
import java.util.List;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.server.ResponseStatusException;
import tools.jackson.databind.json.JsonMapper;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

class HomeInicialServiceTest {
    @TempDir Path media;
    private final PublicidadService publicidadesService = mock(PublicidadService.class);
    private final PublicidadRepository publicidades = mock(PublicidadRepository.class);
    private final OfertaRepository ofertas = mock(OfertaRepository.class);
    private final ImagenService imagenes = mock(ImagenService.class);
    private final EntityManager entidades = mock(EntityManager.class);
    private final JdbcTemplate jdbc = mock(JdbcTemplate.class);
    private final JsonMapper json = JsonMapper.builder().build();
    private ValidatorFactory validadores;
    private HomeInicialService servicio;

    @BeforeEach void preparar() {
        validadores = Validation.buildDefaultValidatorFactory();
        servicio = new HomeInicialService(media.toString(), json, publicidadesService,
                publicidades, ofertas, imagenes, validadores.getValidator(), jdbc, entidades);
        when(jdbc.queryForObject(anyString(), eq(Boolean.class))).thenReturn(false);
        when(publicidades.findAll()).thenReturn(List.of(original("seguridad"), original("maderas")));
    }
    @AfterEach void cerrar() { validadores.close(); }

    private Publicidad original(String id) {
        var p = new Publicidad();
        p.setId(id); p.setEstilo(id); p.setSubtitulo(""); p.setActivo(true);
        p.setTamanoTitulo(60); p.setTamanoSubtitulo(24);
        boolean seguridad = id.equals("seguridad");
        p.setOrden(seguridad ? 0 : 1);
        p.setTitulo(seguridad ? "Protección para la construcción: equípate seguro" : "Maderas estructurales para tu construcción");
        p.setEnlace(seguridad ? "/catalogo?categoria=Seguridad" : "/catalogo?categoria=Maderas");
        return p;
    }

    private PublicidadResponse ejemplo(boolean activo) {
        var tarjeta = new Oferta();
        tarjeta.setPublicidadId("campana"); tarjeta.setIndice(0);
        tarjeta.setImagen("/media/productos/oferta.png"); tarjeta.setEnlace("/producto/1");
        tarjeta.setAlt("Taladro en oferta"); tarjeta.setFecha(Instant.now());
        return new PublicidadResponse("campana", "Ofertas del taller", "Equipa tu próximo proyecto",
                "/catalogo", "cartel", 64, 26, activo, 2, List.of(tarjeta));
    }

    private Path escribir(List<PublicidadResponse> lista) throws Exception {
        var archivo = media.resolve("home/publicidades.json");
        Files.createDirectories(archivo.getParent());
        Files.writeString(archivo, json.writeValueAsString(new HomeInicialService.Archivo(1, lista)));
        return archivo;
    }

    @Test void exportaLosTextosLasTarjetasYElEstadoEnUnArchivoPortable() throws Exception {
        when(publicidadesService.listar()).thenReturn(List.of(ejemplo(false)));
        var resultado = servicio.guardar();
        var archivo = media.resolve("home/publicidades.json");
        var recuperado = json.readValue(Files.readString(archivo), HomeInicialService.Archivo.class);
        assertEquals("media/home/publicidades.json", resultado.archivo());
        assertEquals(1, resultado.publicidades());
        assertEquals("Equipa tu próximo proyecto", recuperado.publicidades().get(0).subtitulo());
        assertFalse(recuperado.publicidades().get(0).activo());
        assertEquals("/media/productos/oferta.png", recuperado.publicidades().get(0).ofertas().get(0).getImagen());
        try (var archivos = Files.list(archivo.getParent())) { assertEquals(1, archivos.count()); }
    }

    @Test void actualizarElHomeInicialReemplazaElArchivoAnteriorCompleto() throws Exception {
        var archivo = escribir(List.of(ejemplo(false)));
        when(publicidadesService.listar()).thenReturn(List.of(ejemplo(true)));
        servicio.guardar();
        var recuperado = json.readValue(Files.readString(archivo), HomeInicialService.Archivo.class);
        assertTrue(recuperado.publicidades().get(0).activo());
    }

    @Test void unaBaseNuevaRecuperaElHomeYLasTarjetasGuardadas() throws Exception {
        escribir(List.of(ejemplo(false)));
        servicio.inicializar();
        verify(publicidades).deleteAllInBatch();
        verify(entidades).clear();
        verify(publicidades).saveAndFlush(argThat(p -> p.getId().equals("campana") && !p.isActivo()
                && p.getTamanoTitulo() == 64 && p.getSubtitulo().equals("Equipa tu próximo proyecto")));
        verify(ofertas).save(argThat(o -> o.getPublicidadId().equals("campana") && o.getIndice() == 0));
        verify(jdbc).update("UPDATE home_inicial_estado SET inicializado = true WHERE id = 1");
    }

    @Test void noSobrescribeUnaBaseYaPersonalizada() throws Exception {
        escribir(List.of(ejemplo(true)));
        when(ofertas.count()).thenReturn(1L);
        servicio.inicializar();
        verify(publicidades, never()).deleteAllInBatch();
        verify(ofertas, never()).deleteAllInBatch();
        verify(jdbc).update("UPDATE home_inicial_estado SET inicializado = true WHERE id = 1");
    }

    @Test void losReiniciosNoVuelvenAImportarElArchivoInicial() throws Exception {
        escribir(List.of(ejemplo(true)));
        when(jdbc.queryForObject(anyString(), eq(Boolean.class))).thenReturn(true);
        servicio.inicializar();
        verifyNoInteractions(publicidades, ofertas, imagenes);
    }

    @Test void sinArchivoConservaLosBloquesOriginales() throws Exception {
        servicio.inicializar();
        verifyNoInteractions(publicidades, ofertas);
        verify(jdbc).update("UPDATE home_inicial_estado SET inicializado = true WHERE id = 1");
    }

    @Test void unArchivoInvalidoNoBorraLasPublicidadesActuales() throws Exception {
        escribir(List.of(ejemplo(true), ejemplo(true)));
        assertThrows(ResponseStatusException.class, () -> servicio.inicializar());
        verify(publicidades, never()).deleteAllInBatch();
        verify(ofertas, never()).deleteAllInBatch();
        verify(jdbc, never()).update(anyString());
    }

    @Test void unaImagenFaltanteNoReemplazaUnArchivoInicialValido() throws Exception {
        var archivo = escribir(List.of(ejemplo(false)));
        var anterior = Files.readString(archivo);
        when(publicidadesService.listar()).thenReturn(List.of(ejemplo(true)));
        doThrow(new ResponseStatusException(org.springframework.http.HttpStatus.BAD_REQUEST, "Imagen inexistente"))
                .when(imagenes).validarReferencia(anyString());
        assertThrows(ResponseStatusException.class, () -> servicio.guardar());
        assertEquals(anterior, Files.readString(archivo));
    }
}
