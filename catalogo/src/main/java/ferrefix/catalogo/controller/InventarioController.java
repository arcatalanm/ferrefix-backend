package ferrefix.catalogo.controller;

import ferrefix.catalogo.dto.DescuentoStock;
import ferrefix.catalogo.service.InventarioService;
import io.swagger.v3.oas.annotations.Hidden;
import jakarta.validation.Valid;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.UUID;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@Hidden
@RestController
@RequestMapping("/internal/inventario/pedidos")
public class InventarioController {
    private final InventarioService inventario;
    private final String token;

    public InventarioController(InventarioService inventario,
            @Value("${app.inventario.token:}") String token) {
        this.inventario = inventario;
        this.token = token;
    }

    @PutMapping("/{id}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void descontar(@PathVariable UUID id,
            @RequestHeader(value = "X-Inventario-Token", defaultValue = "") String recibido,
            @Valid @RequestBody DescuentoStock datos) {
        if (token.length() < 32 || !MessageDigest.isEqual(token.getBytes(StandardCharsets.UTF_8), recibido.getBytes(StandardCharsets.UTF_8)))
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Acceso interno no autorizado.");
        inventario.descontar(id.toString(), datos);
    }
}
