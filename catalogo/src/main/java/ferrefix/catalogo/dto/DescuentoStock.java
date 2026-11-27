package ferrefix.catalogo.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.List;

public record DescuentoStock(@NotEmpty @Size(max = 100) List<@NotNull @Valid Item> items) {
    public record Item(@NotBlank @Size(max = 36) String idProducto,
                       @Min(1) @Max(999) int cantidad) {}
}
