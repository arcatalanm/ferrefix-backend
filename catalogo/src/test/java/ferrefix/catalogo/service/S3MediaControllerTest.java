package ferrefix.catalogo.service;

import ferrefix.catalogo.controller.S3MediaController;
import org.junit.jupiter.api.Test;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.web.server.ResponseStatusException;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class S3MediaControllerTest {
    private final S3MediaService media = mock(S3MediaService.class);
    private final S3MediaController controller = new S3MediaController(media);

    @Test void noExponeExportacionDelHomeNiRutasFueraDeImagenes() {
        var request = new MockHttpServletRequest("GET", "/media/home/publicidades.json");
        assertThrows(ResponseStatusException.class, () -> controller.imagen("home", "publicidades.json", request));
        assertThrows(ResponseStatusException.class, () -> controller.imagen("productos", "../secreto.png", request));
        verifyNoInteractions(media);
    }

    @Test void headDeMaquinariaCompruebaObjetoSinDescargarlo() {
        when(media.existe("maquinarias/betonera.webp")).thenReturn(true);
        var response = controller.imagen("maquinarias", "betonera.webp",
            new MockHttpServletRequest("HEAD", "/media/maquinarias/betonera.webp"));
        assertEquals(200, response.getStatusCode().value());
        assertEquals("image/webp", response.getHeaders().getContentType().toString());
        assertNull(response.getBody());
        verify(media).existe("maquinarias/betonera.webp");
        verifyNoMoreInteractions(media);
    }
}
