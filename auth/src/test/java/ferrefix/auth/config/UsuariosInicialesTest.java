package ferrefix.auth.config;

import ferrefix.auth.dto.AuthDtos;
import ferrefix.auth.model.Rol;
import ferrefix.auth.model.Usuario;
import ferrefix.auth.repository.UsuarioRepository;
import java.lang.reflect.Proxy;
import java.util.*;
import org.junit.jupiter.api.Test;
import org.springframework.core.env.MapPropertySource;
import org.springframework.core.env.StandardEnvironment;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import static org.junit.jupiter.api.Assertions.*;

class UsuariosInicialesTest {
    private final BCryptPasswordEncoder passwords = new BCryptPasswordEncoder(4);
    private final Map<String, Usuario> rows = new HashMap<>();
    private final Map<String, Object> properties = new HashMap<>();
    private final UsuarioRepository repository = (UsuarioRepository) Proxy.newProxyInstance(
            UsuarioRepository.class.getClassLoader(), new Class<?>[]{UsuarioRepository.class}, (proxy, method, args) -> {
                return switch (method.getName()) {
                    case "findByEmail" -> Optional.ofNullable(rows.get(args[0]));
                    case "saveAndFlush" -> { var usuario = (Usuario) args[0]; rows.put(usuario.getEmail(), usuario); yield usuario; }
                    default -> throw new UnsupportedOperationException(method.getName());
                };
            });

    UsuariosInicialesTest() {
        for (String key : List.of("admin", "cliente1", "cliente2")) {
            String email = key + "@example.com";
            properties.put("app.seed." + key + "-email", email);
            properties.put("app.seed." + key + "-password", "nueva-clave-segura");
            rows.put(email, Usuario.inicial(key, email, passwords.encode("clave-anterior"), key.equals("admin") ? Rol.ADMIN : Rol.CLIENTE));
        }
    }
    private void ejecutar() {
        var env = new StandardEnvironment();
        env.getPropertySources().addFirst(new MapPropertySource("test", properties));
        new UsuariosIniciales(repository, passwords, env).run(null);
    }
    @Test void noCambiaContrasenasDuranteUnArranqueNormal() {
        ejecutar();
        assertTrue(passwords.matches("clave-anterior", rows.get("admin@example.com").getPasswordHash()));
    }
    @Test void sincronizaSoloElAdministradorCuandoSeSolicitaExplicitamente() {
        properties.put("app.seed.sync-admin", true);
        ejecutar();
        assertTrue(passwords.matches("nueva-clave-segura", rows.get("admin@example.com").getPasswordHash()));
        assertTrue(passwords.matches("clave-anterior", rows.get("cliente1@example.com").getPasswordHash()));
        assertEquals(Rol.CLIENTE, rows.get("cliente1@example.com").getRol());
        String hash = rows.get("admin@example.com").getPasswordHash();
        ejecutar();
        assertEquals(hash, rows.get("admin@example.com").getPasswordHash());
    }
    @Test void noPromueveClientesSiElCorreoConfiguradoNoEsAdministrador() {
        properties.put("app.seed.sync-admin", true);
        rows.put("admin@example.com", Usuario.inicial("Cliente", "admin@example.com", passwords.encode("clave-cliente"), Rol.CLIENTE));
        assertThrows(IllegalStateException.class, this::ejecutar);
        assertEquals(Rol.CLIENTE, rows.get("admin@example.com").getRol());
        assertTrue(passwords.matches("clave-cliente", rows.get("admin@example.com").getPasswordHash()));
    }
    @Test void unAdministradorNuevoSeCreaConLaClaveConfigurada() {
        rows.remove("admin@example.com");
        ejecutar();
        assertEquals(Rol.ADMIN, rows.get("admin@example.com").getRol());
        assertTrue(passwords.matches("nueva-clave-segura", rows.get("admin@example.com").getPasswordHash()));
    }
    @Test void perfilYRegistroNoAlmacenanDireccionRegionNiComuna() {
        for (Class<?> type : List.of(AuthDtos.Registro.class, AuthDtos.Perfil.class, AuthDtos.UsuarioResponse.class)) {
            var names = Arrays.stream(type.getRecordComponents()).map(component -> component.getName()).toList();
            assertFalse(names.contains("direccion")); assertFalse(names.contains("region")); assertFalse(names.contains("comuna"));
        }
        var usuario = Usuario.inicial("Cliente", "c@example.com", "hash", Rol.CLIENTE);
        usuario.actualizarPerfil("Pedro", "", "Soto", "", "12345678-5", "912345678");
        assertEquals("Pedro", AuthDtos.UsuarioResponse.from(usuario).nombre());
    }
}
