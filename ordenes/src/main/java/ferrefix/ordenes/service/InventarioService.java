package ferrefix.ordenes.service;

import ferrefix.ordenes.model.Pedido;
import ferrefix.ordenes.repository.PedidoRepository;
import java.sql.Timestamp;
import java.time.Instant;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.TransactionDefinition;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.event.TransactionPhase;
import org.springframework.transaction.event.TransactionalEventListener;
import org.springframework.transaction.support.TransactionTemplate;

/** Outbox persistente: un pago confirmado nunca pierde su descuento por un fallo de red. */
@Service
public class InventarioService {
    private static final Logger log = LoggerFactory.getLogger(InventarioService.class);
    public record Pendiente(String idPedido) {}
    private final JdbcTemplate jdbc;
    private final CatalogoClient catalogo;
    private final PedidoRepository pedidos;
    private final ApplicationEventPublisher eventos;
    private final TransactionTemplate transaccion;

    public InventarioService(JdbcTemplate jdbc, CatalogoClient catalogo, PedidoRepository pedidos,
            ApplicationEventPublisher eventos, PlatformTransactionManager gestor) {
        this.jdbc = jdbc;
        this.catalogo = catalogo;
        this.pedidos = pedidos;
        this.eventos = eventos;
        transaccion = new TransactionTemplate(gestor);
        transaccion.setPropagationBehavior(TransactionDefinition.PROPAGATION_REQUIRES_NEW);
    }

    @Transactional(propagation = Propagation.MANDATORY)
    public void programar(Pedido pedido) {
        jdbc.update("INSERT INTO inventario_pendiente (id_pedido, intentos, sincronizado, siguiente_intento) VALUES (?, 0, false, ?) ON DUPLICATE KEY UPDATE id_pedido = id_pedido",
                pedido.idOrden(), Timestamp.from(Instant.now()));
        eventos.publishEvent(new Pendiente(pedido.idOrden()));
    }

    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    public void alConfirmar(Pendiente evento) { sincronizar(evento.idPedido()); }

    @Scheduled(fixedDelayString = "${app.inventario.reintento-ms:15000}", initialDelayString = "15000")
    public void reintentar() {
        var pendientes = jdbc.queryForList("SELECT id_pedido FROM inventario_pendiente WHERE sincronizado = false AND siguiente_intento <= ? ORDER BY siguiente_intento, id_pedido LIMIT 50",
                String.class, Timestamp.from(Instant.now()));
        pendientes.forEach(this::sincronizar);
    }

    public void sincronizar(String idPedido) {
        try {
            transaccion.executeWithoutResult(status -> {
                var pendientes = jdbc.queryForList("SELECT intentos FROM inventario_pendiente WHERE id_pedido = ? AND sincronizado = false FOR UPDATE", Integer.class, idPedido);
                if (pendientes.isEmpty()) return;
                try {
                    catalogo.descontarStock(pedidos.buscar(idPedido));
                    jdbc.update("UPDATE inventario_pendiente SET sincronizado = true, ultimo_error = NULL WHERE id_pedido = ?", idPedido);
                } catch (RuntimeException ex) {
                    int intentos = pendientes.getFirst() + 1;
                    jdbc.update("UPDATE inventario_pendiente SET intentos = ?, ultimo_error = ?, siguiente_intento = ? WHERE id_pedido = ?",
                            intentos, "No se pudo descontar el inventario; revisar Catalogo.",
                            Timestamp.from(Instant.now().plusSeconds(Math.min(300, 15L * intentos))), idPedido);
                    // No registrar request/headers: contienen la credencial interna.
                    log.error("Inventario pendiente para pedido {} (intento {}). Revisar disponibilidad y stock en Catalogo.", idPedido, intentos);
                }
            });
        } catch (RuntimeException ex) {
            // El pedido y el outbox ya estan confirmados. El scheduler lo recuperara.
            log.error("No se pudo procesar el inventario del pedido {}. Se conserva pendiente para reintentar.", idPedido);
        }
    }
}
