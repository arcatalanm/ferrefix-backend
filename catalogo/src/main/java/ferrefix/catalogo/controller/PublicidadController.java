package ferrefix.catalogo.controller;

import ferrefix.catalogo.dto.PublicidadRequest;
import ferrefix.catalogo.dto.PublicidadResponse;
import ferrefix.catalogo.service.PublicidadService;
import ferrefix.catalogo.service.HomeInicialService;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

@RestController @RequestMapping("/api/v1/catalogo/publicidades")
public class PublicidadController {
    private final PublicidadService publicidades;
    private final HomeInicialService home;
    public PublicidadController(PublicidadService publicidades, HomeInicialService home) {
        this.publicidades = publicidades;
        this.home = home;
    }

    @PostMapping("/home-inicial")
    @io.swagger.v3.oas.annotations.security.SecurityRequirement(name = "bearerAuth")
    public HomeInicialService.Resultado guardarHomeInicial() { return home.guardar(); }

    @GetMapping public List<PublicidadResponse> listar() { return publicidades.listar(); }

    @PostMapping @ResponseStatus(HttpStatus.CREATED)
    @io.swagger.v3.oas.annotations.security.SecurityRequirement(name = "bearerAuth")
    public PublicidadResponse crear(@Valid @RequestBody PublicidadRequest datos) {
        return publicidades.crear(datos);
    }

    @PutMapping("/{id}")
    @io.swagger.v3.oas.annotations.security.SecurityRequirement(name = "bearerAuth")
    public PublicidadResponse actualizar(@PathVariable String id, @Valid @RequestBody PublicidadRequest datos) {
        return publicidades.actualizar(id, datos);
    }
}
