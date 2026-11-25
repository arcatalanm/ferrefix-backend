package ferrefix.arriendos.dto;

import java.util.stream.Stream;

@com.fasterxml.jackson.annotation.JsonIgnoreProperties(ignoreUnknown = true)
public record PerfilUsuario(String idUsuario, String nombre, String segNombre, String apellidoPaterno,
        String apellidoMaterno, String email, String rol, String rut,
        String telefono, String direccion, String region, String comuna) {
    public boolean administrador() { return "admin".equals(rol); }
    public boolean datosClienteCompletos() {
        return Stream.of(nombre, apellidoPaterno, email, rut, telefono, direccion, region, comuna)
                .allMatch(s -> s != null && !s.isBlank());
    }
    public String nombreCompleto() {
        return Stream.of(nombre, segNombre, apellidoPaterno, apellidoMaterno)
                .filter(s -> s != null && !s.isBlank()).map(String::strip)
                .collect(java.util.stream.Collectors.joining(" "));
    }
}
