package ferrefix.catalogo.repository;

import ferrefix.catalogo.model.Oferta;
import ferrefix.catalogo.model.OfertaId;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

public interface OfertaRepository extends JpaRepository<Oferta, OfertaId> {
    List<Oferta> findByPublicidadIdOrderByIndice(String publicidadId);
}
