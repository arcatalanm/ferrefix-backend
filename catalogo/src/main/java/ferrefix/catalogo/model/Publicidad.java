package ferrefix.catalogo.model;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

@Entity @Table(name = "publicidades") @Getter @Setter
public class Publicidad {
    @Id @Column(length = 36) private String id;
    @Column(nullable = false, length = 100) private String titulo;
    @Column(nullable = false, length = 160) private String subtitulo;
    @Column(nullable = false, length = 500) private String enlace;
    @Column(nullable = false, length = 20) private String estilo;
    @Column(nullable = false) private int tamanoTitulo;
    @Column(nullable = false) private int tamanoSubtitulo;
    @Column(nullable = false) private boolean activo;
    @Column(nullable = false) private int orden;
}
