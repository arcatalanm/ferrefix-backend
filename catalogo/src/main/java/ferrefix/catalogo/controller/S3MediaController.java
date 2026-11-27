package ferrefix.catalogo.controller;

import ferrefix.catalogo.service.S3MediaService;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.core.io.InputStreamResource;

@RestController
@ConditionalOnProperty(name = "app.media.storage", havingValue = "s3")
public class S3MediaController {
    private final S3MediaService media;
    public S3MediaController(S3MediaService media) { this.media = media; }

    @RequestMapping(value = "/media/{carpeta}/{nombre}", method = {RequestMethod.GET, RequestMethod.HEAD})
    public ResponseEntity<InputStreamResource> imagen(@PathVariable String carpeta,
            @PathVariable String nombre, jakarta.servlet.http.HttpServletRequest request) {
        if (!carpeta.matches("productos|maquinarias")
                || !(nombre.matches("[a-zA-Z0-9_-]+\\.(webp|png|jpg|jpeg)")
                    || (carpeta.equals("productos") && nombre.equals("sin-imagen.svg"))))
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        String key = carpeta + "/" + nombre;
        MediaType tipo = MediaType.parseMediaType(nombre.endsWith(".svg") ? "image/svg+xml"
            : nombre.endsWith(".webp") ? "image/webp" : nombre.endsWith(".png") ? "image/png" : "image/jpeg");
        if (request.getMethod().equals("HEAD")) {
            if (!media.existe(key)) throw new ResponseStatusException(HttpStatus.NOT_FOUND);
            return ResponseEntity.ok().contentType(tipo).build();
        }
        // Abrir antes de enviar cabeceras para devolver 404 si el objeto no existe.
        var input = media.leer(key);
        return ResponseEntity.ok().contentType(tipo).contentLength(input.response().contentLength())
            .body(new InputStreamResource(input));
    }
}
