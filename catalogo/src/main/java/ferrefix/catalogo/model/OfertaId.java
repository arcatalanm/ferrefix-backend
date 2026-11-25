package ferrefix.catalogo.model;

import java.io.Serializable;
import java.util.Objects;

public class OfertaId implements Serializable {
    public Integer indice;
    public String publicidadId;
    public OfertaId() {}
    public OfertaId(Integer indice, String publicidadId) {
        this.indice = indice;
        this.publicidadId = publicidadId;
    }
    @Override public boolean equals(Object otro) {
        return otro instanceof OfertaId id && Objects.equals(indice, id.indice)
                && Objects.equals(publicidadId, id.publicidadId);
    }
    @Override public int hashCode() { return Objects.hash(indice, publicidadId); }
}
