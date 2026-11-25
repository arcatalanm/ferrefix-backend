package ferrefix.catalogo.service;

import ferrefix.catalogo.dto.OfertaRequest;
import ferrefix.catalogo.dto.PublicidadRequest;
import ferrefix.catalogo.dto.PublicidadResponse;
import ferrefix.catalogo.model.Publicidad;
import ferrefix.catalogo.repository.OfertaRepository;
import ferrefix.catalogo.repository.PublicidadRepository;
import jakarta.validation.Validator;
import jakarta.persistence.EntityManager;
import java.io.IOException;
import java.nio.file.*;
import java.time.Instant;
import java.util.HashSet;
import java.util.List;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import tools.jackson.databind.ObjectMapper;

@Service
public class HomeInicialService {
    public record Archivo(int version, List<PublicidadResponse> publicidades) {}
    public record Resultado(String archivo, int publicidades) {}
    private final Path archivo;
    private final ObjectMapper json;
    private final PublicidadService servicio;
    private final PublicidadRepository publicidades;
    private final OfertaRepository ofertas;
    private final ImagenService imagenes;
    private final Validator validator;
    private final JdbcTemplate jdbc;
    private final EntityManager entidades;

    public HomeInicialService(@Value("${app.media.directory}") String media, ObjectMapper json,
            PublicidadService servicio, PublicidadRepository publicidades, OfertaRepository ofertas,
            ImagenService imagenes, Validator validator, JdbcTemplate jdbc, EntityManager entidades) {
        archivo = Path.of(media).toAbsolutePath().normalize().resolve("home/publicidades.json");
        this.json = json;
        this.servicio = servicio;
        this.publicidades = publicidades;
        this.ofertas = ofertas;
        this.imagenes = imagenes;
        this.validator = validator;
        this.jdbc = jdbc;
        this.entidades = entidades;
    }

    @Transactional(readOnly = true)
    public synchronized Resultado guardar() {
        var datos = new Archivo(1, servicio.listar());
        validar(datos);
        Path temporal = null;
        try {
            Files.createDirectories(archivo.getParent());
            temporal = Files.createTempFile(archivo.getParent(), "home-", ".tmp");
            Files.writeString(temporal, json.writerWithDefaultPrettyPrinter().writeValueAsString(datos));
            try {
                Files.move(temporal, archivo, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
            } catch (AtomicMoveNotSupportedException ex) {
                Files.move(temporal, archivo, StandardCopyOption.REPLACE_EXISTING);
            }
            return new Resultado("media/home/publicidades.json", datos.publicidades().size());
        } catch (IOException ex) {
            throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,
                    "No se pudo guardar el Home inicial en la carpeta media.", ex);
        } finally {
            if (temporal != null) {
                try { Files.deleteIfExists(temporal); } catch (IOException ignored) { /* conservar el resultado principal */ }
            }
        }
    }

    @Transactional
    public void inicializar() throws IOException {
        Boolean inicializado = jdbc.queryForObject(
                "SELECT inicializado FROM home_inicial_estado WHERE id = 1 FOR UPDATE", Boolean.class);
        if (Boolean.TRUE.equals(inicializado)) return;
        // Las bases que ya fueron personalizadas conservan sus datos actuales.
        if (Files.isRegularFile(archivo) && esHomeOriginal()) {
            var datos = json.readValue(Files.readString(archivo), Archivo.class);
            validar(datos);
            ofertas.deleteAllInBatch();
            publicidades.deleteAllInBatch();
            entidades.clear();
            for (var p : datos.publicidades()) {
                var entidad = new Publicidad();
                entidad.setId(p.id());
                entidad.setTitulo(p.titulo());
                entidad.setSubtitulo(p.subtitulo());
                entidad.setEnlace(p.enlace());
                entidad.setEstilo(p.estilo());
                entidad.setTamanoTitulo(p.tamanoTitulo());
                entidad.setTamanoSubtitulo(p.tamanoSubtitulo());
                entidad.setActivo(p.activo());
                entidad.setOrden(p.orden());
                publicidades.saveAndFlush(entidad);
                for (var tarjeta : p.ofertas()) {
                    tarjeta.setFecha(Instant.now());
                    ofertas.save(tarjeta);
                }
            }
        }
        jdbc.update("UPDATE home_inicial_estado SET inicializado = true WHERE id = 1");
    }

    private boolean esHomeOriginal() {
        if (ofertas.count() != 0) return false;
        var existentes = publicidades.findAll();
        if (existentes.size() != 2) return false;
        return existentes.stream().allMatch(p -> {
            boolean seguridad = "seguridad".equals(p.getId());
            if (!seguridad && !"maderas".equals(p.getId())) return false;
            return p.getTitulo().equals(seguridad ? "Protección para la construcción: equípate seguro" : "Maderas estructurales para tu construcción")
                    && p.getSubtitulo().isEmpty() && p.getEstilo().equals(p.getId())
                    && p.getEnlace().equals(seguridad ? "/catalogo?categoria=Seguridad" : "/catalogo?categoria=Maderas")
                    && p.isActivo() && p.getOrden() == (seguridad ? 0 : 1)
                    && p.getTamanoTitulo() == 60 && p.getTamanoSubtitulo() == 24;
        });
    }

    private void validar(Archivo datos) {
        if (datos == null || datos.version() != 1 || datos.publicidades() == null)
            throw invalido("El archivo del Home inicial tiene un formato inválido.");
        var ids = new HashSet<String>();
        for (var p : datos.publicidades()) {
            if (p == null || p.id() == null || !p.id().matches("[a-zA-Z0-9_-]{1,36}") || !ids.add(p.id()))
                throw invalido("El Home inicial contiene identificadores inválidos o repetidos.");
            var campos = new PublicidadRequest(p.titulo(), p.subtitulo(), p.enlace(), p.estilo(),
                    p.tamanoTitulo(), p.tamanoSubtitulo(), p.activo(), p.orden());
            if (!validator.validate(campos).isEmpty() || p.ofertas() == null || p.ofertas().size() > 4)
                throw invalido("Revisa los datos y las tarjetas de la publicidad " + p.id() + ".");
            var posiciones = new HashSet<Integer>();
            for (var tarjeta : p.ofertas()) {
                if (tarjeta == null || tarjeta.getIndice() == null || tarjeta.getIndice() < 0 || tarjeta.getIndice() > 3
                        || !posiciones.add(tarjeta.getIndice()) || !p.id().equals(tarjeta.getPublicidadId()))
                    throw invalido("El Home inicial contiene posiciones de tarjeta inválidas.");
                if (!validator.validate(new OfertaRequest(tarjeta.getImagen(), tarjeta.getEnlace(), tarjeta.getAlt())).isEmpty())
                    throw invalido("El Home inicial contiene una tarjeta inválida.");
                imagenes.validarReferencia(tarjeta.getImagen());
            }
        }
    }

    private ResponseStatusException invalido(String mensaje) {
        return new ResponseStatusException(HttpStatus.BAD_REQUEST, mensaje);
    }
}
