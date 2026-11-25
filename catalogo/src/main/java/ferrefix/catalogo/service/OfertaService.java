package ferrefix.catalogo.service;

import ferrefix.catalogo.dto.OfertaRequest;
import ferrefix.catalogo.model.Oferta;
import ferrefix.catalogo.model.OfertaId;
import ferrefix.catalogo.repository.OfertaRepository;
import ferrefix.catalogo.repository.PublicidadRepository;
import java.time.Instant;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

@Service
@Transactional
public class OfertaService {
    private final OfertaRepository ofertas;
    private final ImagenService imagenes;
    private final PublicidadRepository publicidades;
    public OfertaService(OfertaRepository ofertas, ImagenService imagenes, PublicidadRepository publicidades) {
        this.ofertas = ofertas;
        this.imagenes = imagenes;
        this.publicidades = publicidades;
    }

    @Transactional(readOnly = true)
    public List<Oferta> listar(String publicidad) { return ofertas.findByPublicidadIdOrderByIndice(publicidad); }

    public Oferta guardar(int indice, String publicidad, OfertaRequest datos) {
        if (!publicidades.existsById(publicidad))
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "La publicidad ya no existe.");
        imagenes.validarReferencia(datos.imagen());
        var oferta = new Oferta();
        oferta.setIndice(indice);
        oferta.setPublicidadId(publicidad);
        oferta.setImagen(datos.imagen());
        oferta.setEnlace(datos.enlace());
        oferta.setAlt(datos.alt());
        oferta.setFecha(Instant.now());
        return ofertas.save(oferta);
    }

    public void eliminar(int indice, String publicidad) { ofertas.deleteById(new OfertaId(indice, publicidad)); }
}
