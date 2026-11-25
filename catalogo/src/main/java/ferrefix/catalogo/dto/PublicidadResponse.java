package ferrefix.catalogo.dto;

import ferrefix.catalogo.model.Oferta;
import ferrefix.catalogo.model.Publicidad;
import java.util.List;

public record PublicidadResponse(String id, String titulo, String subtitulo, String enlace,
        String estilo, int tamanoTitulo, int tamanoSubtitulo, boolean activo, int orden, List<Oferta> ofertas) {
    public static PublicidadResponse de(Publicidad publicidad, List<Oferta> ofertas) {
        return new PublicidadResponse(publicidad.getId(), publicidad.getTitulo(), publicidad.getSubtitulo(),
                publicidad.getEnlace(), publicidad.getEstilo(), publicidad.getTamanoTitulo(),
                publicidad.getTamanoSubtitulo(), publicidad.isActivo(), publicidad.getOrden(), ofertas);
    }
}
