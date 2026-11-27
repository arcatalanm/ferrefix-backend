package ferrefix.arriendos.service;

import ferrefix.arriendos.dto.ArriendosDtos.*;
import ferrefix.arriendos.dto.PerfilUsuario;
import ferrefix.arriendos.model.*;
import ferrefix.arriendos.repository.*;
import jakarta.validation.Validation;
import java.lang.reflect.Proxy;
import java.math.BigDecimal;
import java.time.*;
import java.util.*;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import static org.junit.jupiter.api.Assertions.*;

class ArriendosServiceTest {
    private final Maquina maquina = maquina();
    private Arriendo guardado;
    private final MaquinaRepository maquinas = (MaquinaRepository) Proxy.newProxyInstance(
        MaquinaRepository.class.getClassLoader(), new Class<?>[]{MaquinaRepository.class}, (proxy, method, args) -> {
            if (method.getName().equals("bloquear")) return Optional.of(maquina);
            throw new UnsupportedOperationException(method.getName());
        });
    private final ArriendoRepository arriendos = (ArriendoRepository) Proxy.newProxyInstance(
        ArriendoRepository.class.getClassLoader(), new Class<?>[]{ArriendoRepository.class}, (proxy, method, args) -> {
            if (method.getName().startsWith("existsByMaquina")) return false;
            if (method.getName().equals("save")) { guardado = (Arriendo) args[0]; return guardado; }
            throw new UnsupportedOperationException(method.getName());
        });
    private final ArriendosService servicio = new ArriendosService(maquinas, arriendos);
    private static Maquina maquina() {
        var result = new Maquina(); result.setId("m1"); result.setNombre("Betonera"); result.setMarca("Ingco");
        result.setTarifaDia(new BigDecimal("10000")); result.setEstado(Maquina.Estado.DISPONIBLE); return result;
    }
    private ArriendoRequest solicitud() {
        var hoy = LocalDate.now(ZoneId.of("America/Santiago"));
        return new ArriendoRequest("m1", hoy, hoy.plusDays(2), "Obra Nueva 456", "Región Metropolitana", "Providencia");
    }
    @Test void usaIdentidadYTelefonoDeLaSesionYEntregaDelContrato() {
        var perfil = new PerfilUsuario("u1", "Pedro", "Luis", "Soto", "", "p@example.com", "cliente", "12345678-5", "912345678");
        var resultado = servicio.crearArriendo(solicitud(), perfil);
        assertEquals("Pedro Luis Soto", resultado.usuario().nombre());
        assertEquals("912345678", resultado.usuario().telefono());
        assertEquals("Obra Nueva 456", resultado.usuario().direccion());
        assertEquals("Providencia", resultado.usuario().comuna());
        assertEquals(new BigDecimal("30000"), resultado.totalPagar());
        assertEquals("u1", guardado.getIdUsuario());
    }
    @Test void permiteCuentaExistenteSinPedirDatosPersonalesAdicionales() {
        var perfil = new PerfilUsuario("u1", "Cliente", null, null, null, "c@example.com", "cliente", null, null);
        var resultado = servicio.crearArriendo(solicitud(), perfil);
        assertEquals("", resultado.usuario().telefono());
        assertEquals("", resultado.usuario().rut());
    }
    @Test void exigeAutenticacion() {
        var error = assertThrows(ResponseStatusException.class, () -> servicio.crearArriendo(solicitud(), null));
        assertEquals(HttpStatus.UNAUTHORIZED, error.getStatusCode());
        assertNull(guardado);
    }
    @Test void validaUbicacionSinExigirTelefonoEnElCuerpo() {
        try (var factory = Validation.buildDefaultValidatorFactory()) {
            assertTrue(factory.getValidator().validate(solicitud()).isEmpty());
            var incomplete = new ArriendoRequest("m1", solicitud().fechaInicio(), solicitud().fechaTermino(), "", "", "");
            var fields = factory.getValidator().validate(incomplete).stream().map(v -> v.getPropertyPath().toString()).collect(java.util.stream.Collectors.toSet());
            assertEquals(Set.of("direccion", "region", "comuna"), fields);
        }
    }
}
