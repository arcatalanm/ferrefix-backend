package ferrefix.catalogo.service;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Service;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import jakarta.annotation.PreDestroy;
import software.amazon.awssdk.core.sync.RequestBody;
import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.s3.S3Client;
import software.amazon.awssdk.services.s3.model.S3Exception;

@Service
@ConditionalOnProperty(name = "app.media.storage", havingValue = "s3")
public class S3MediaService {
    private final S3Client client;
    private final String bucket;
    private final String prefix;

    @org.springframework.beans.factory.annotation.Autowired
    public S3MediaService(@Value("${app.media.s3.bucket}") String bucket,
                          @Value("${app.media.s3.region}") String region,
                          @Value("${app.media.s3.prefix:}") String prefix) {
        this(S3Client.builder().region(Region.of(region)).build(), bucket, prefix);
    }

    S3MediaService(S3Client client, String bucket, String prefix) {
        if (bucket.isBlank()) throw new IllegalArgumentException("Configura MEDIA_S3_BUCKET");
        this.client = client;
        this.bucket = bucket;
        String normalized = prefix.replaceAll("^/+|/+$", "");
        this.prefix = normalized.isEmpty() ? "" : normalized + "/";
    }

    public boolean existe(String key) {
        try {
            client.headObject(r -> r.bucket(bucket).key(prefix + key));
            return true;
        } catch (S3Exception ex) {
            if (ex.statusCode() == 404) return false;
            throw ex;
        }
    }

    public void guardar(String key, byte[] bytes) {
        client.putObject(r -> r.bucket(bucket).key(prefix + key).contentType("image/png"), RequestBody.fromBytes(bytes));
    }

    public software.amazon.awssdk.core.ResponseInputStream<software.amazon.awssdk.services.s3.model.GetObjectResponse> leer(String key) {
        try {
            return client.getObject(r -> r.bucket(bucket).key(prefix + key));
        } catch (S3Exception ex) {
            if (ex.statusCode() == 404) throw new ResponseStatusException(HttpStatus.NOT_FOUND);
            throw ex;
        }
    }

    @PreDestroy
    public void cerrar() { client.close(); }
}
