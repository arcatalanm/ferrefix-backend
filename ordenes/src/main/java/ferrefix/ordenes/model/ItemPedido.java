package ferrefix.ordenes.model;

import java.math.BigDecimal;

public record ItemPedido(String idProducto, String nombre, int cantidad, BigDecimal precioUnitario) {}
