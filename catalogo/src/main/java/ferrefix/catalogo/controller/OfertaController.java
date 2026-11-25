package ferrefix.catalogo.controller;

import ferrefix.catalogo.model.Oferta;
import ferrefix.catalogo.dto.OfertaRequest;
import ferrefix.catalogo.service.OfertaService;

import jakarta.validation.Valid;
import jakarta.validation.constraints.*;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

@RestController @RequestMapping("/api/v1/catalogo/ofertas") @Validated
public class OfertaController {
    private final OfertaService ofertas;
    public OfertaController(OfertaService ofertas) { this.ofertas = ofertas; }


    @GetMapping public List<Oferta> listar(@RequestParam(defaultValue = "maderas") String publicidad) { return ofertas.listar(publicidad); }

    @PutMapping("/{indice}")
    @io.swagger.v3.oas.annotations.security.SecurityRequirement(name="bearerAuth")
    public Oferta guardar(@PathVariable @Min(0) @Max(3) int indice,
            @RequestParam(defaultValue = "maderas") String publicidad, @Valid @RequestBody OfertaRequest datos) {
        return ofertas.guardar(indice, publicidad, datos);
    }

    @DeleteMapping("/{indice}") @ResponseStatus(HttpStatus.NO_CONTENT)
    @io.swagger.v3.oas.annotations.security.SecurityRequirement(name="bearerAuth")
    public void eliminar(@PathVariable @Min(0) @Max(3) int indice,
            @RequestParam(defaultValue = "maderas") String publicidad) { ofertas.eliminar(indice, publicidad); }
}
