package ferrefix.catalogo.service;

import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.util.Optional;
import java.util.function.Consumer;
import javax.imageio.ImageIO;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import java.nio.file.Path;
import org.springframework.mock.web.MockMultipartFile;
import software.amazon.awssdk.core.sync.RequestBody;
import software.amazon.awssdk.services.s3.S3Client;
import software.amazon.awssdk.services.s3.model.*;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

class S3MediaServiceTest {
    @TempDir Path directory;

    @Test void subirImagenDevuelveReferenciaYGuardaEnCarpetaConfigurada() throws Exception {
        var client = mock(S3Client.class);
        var s3 = new S3MediaService(client, "imagenes", "/demo/media/");
        var imagenes = new ImagenService(directory.toString(), Optional.of(s3));
        var bytes = new ByteArrayOutputStream();
        ImageIO.write(new BufferedImage(2, 2, BufferedImage.TYPE_INT_RGB), "png", bytes);
        String url = imagenes.guardar(new MockMultipartFile("archivo", "foto.png", "image/png", bytes.toByteArray()));
        assertTrue(url.matches("/media/productos/[a-f0-9-]+\\.png"));
        verify(client).putObject(org.mockito.ArgumentMatchers.<Consumer<PutObjectRequest.Builder>>argThat(config -> {
            var builder = PutObjectRequest.builder();
            config.accept(builder);
            var request = builder.build();
            return request.bucket().equals("imagenes") && request.key().equals("demo/media/" + url.substring(7))
                && request.contentType().equals("image/png");
        }), any(RequestBody.class));
        assertFalse(java.nio.file.Files.exists(directory.resolve("productos")));
    }

    @Test void referenciaInicialSeValidaEnS3() throws Exception {
        var client = mock(S3Client.class);
        var s3 = new S3MediaService(client, "imagenes", "media");
        var imagenes = new ImagenService(directory.toString(), Optional.of(s3));
        imagenes.validarReferencia("/media/productos/semilla.webp");
        verify(client).headObject(org.mockito.ArgumentMatchers.<Consumer<HeadObjectRequest.Builder>>argThat(config -> {
            var builder = HeadObjectRequest.builder();
            config.accept(builder);
            return builder.build().key().equals("media/productos/semilla.webp");
        }));
        assertThrows(org.springframework.web.server.ResponseStatusException.class,
            () -> imagenes.validarReferencia("/media/productos/../../secreto.png"));
    }

    @Test void permisosInsuficientesNoSeConfundenConObjetoAusente() {
        var client = mock(S3Client.class);
        var s3 = new S3MediaService(client, "imagenes", "");
        when(client.headObject(any(Consumer.class))).thenThrow(S3Exception.builder().statusCode(403).build());
        assertThrows(S3Exception.class, () -> s3.existe("productos/foto.png"));
        when(client.headObject(any(Consumer.class))).thenThrow(S3Exception.builder().statusCode(404).build());
        assertFalse(s3.existe("productos/foto.png"));
    }
}
