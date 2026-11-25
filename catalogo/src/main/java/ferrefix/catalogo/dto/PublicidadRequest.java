package ferrefix.catalogo.dto;

import jakarta.validation.constraints.*;

public record PublicidadRequest(
        @NotBlank @Size(max = 100) String titulo,
        @NotNull @Size(max = 160) String subtitulo,
        @NotBlank @Size(max = 500) @Pattern(regexp = "^/(?!/)[a-zA-Z0-9/_?=&%#.-]*$") String enlace,
        @NotNull @Pattern(regexp = "cartel|seguridad|maderas") String estilo,
        @NotNull @Min(28) @Max(72) Integer tamanoTitulo,
        @NotNull @Min(14) @Max(32) Integer tamanoSubtitulo,
        @NotNull Boolean activo,
        @NotNull @Min(0) @Max(999) Integer orden) {}
