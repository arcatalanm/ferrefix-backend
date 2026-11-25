package ferrefix.catalogo.service;

import ferrefix.catalogo.dto.PublicidadRequest;
import ferrefix.catalogo.dto.PublicidadResponse;
import ferrefix.catalogo.model.Publicidad;
import ferrefix.catalogo.repository.OfertaRepository;
import ferrefix.catalogo.repository.PublicidadRepository;
import java.util.Comparator;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service @Transactional
public class PublicidadService {
    private final PublicidadRepository publicidades;
    private final OfertaRepository ofertas;

    public PublicidadService(PublicidadRepository publicidades, OfertaRepository ofertas) {
        this.publicidades = publicidades;
        this.ofertas = ofertas;
    }

    @Transactional(readOnly = true)
    public List<PublicidadResponse> listar() {
        var porPublicidad = ofertas.findAll().stream().collect(Collectors.groupingBy(o -> o.getPublicidadId()));
        return publicidades.findAll().stream()
                .sorted(Comparator.comparingInt(Publicidad::getOrden).thenComparing(Publicidad::getId))
                .map(p -> PublicidadResponse.de(p, porPublicidad.getOrDefault(p.getId(), List.of())))
                .toList();
    }

    public PublicidadResponse crear(PublicidadRequest datos) {
        var publicidad = new Publicidad();
        publicidad.setId(UUID.randomUUID().toString());
        aplicar(publicidad, datos);
        return PublicidadResponse.de(publicidades.save(publicidad), List.of());
    }

    public PublicidadResponse actualizar(String id, PublicidadRequest datos) {
        var publicidad = publicidades.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "La publicidad ya no existe."));
        aplicar(publicidad, datos);
        return PublicidadResponse.de(publicidades.save(publicidad), ofertas.findByPublicidadIdOrderByIndice(id));
    }

    private void aplicar(Publicidad p, PublicidadRequest datos) {
        p.setTitulo(datos.titulo().strip());
        p.setSubtitulo(datos.subtitulo().strip());
        p.setEnlace(datos.enlace());
        p.setEstilo(datos.estilo());
        p.setTamanoTitulo(datos.tamanoTitulo());
        p.setTamanoSubtitulo(datos.tamanoSubtitulo());
        p.setActivo(datos.activo());
        p.setOrden(datos.orden());
    }
}
