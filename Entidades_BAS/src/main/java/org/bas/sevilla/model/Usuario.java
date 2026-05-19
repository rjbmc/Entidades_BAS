package org.bas.sevilla.model;

public class Usuario {
    private String id;
    private String email;
    private String username; // Requerido por UsuarioController
    private String password; // Requerido por UsuarioController
    private String nombre;
    private String rol;
    private String entidadesRestringidas; // Requerido por LoginController y SolicitanteController

    public Usuario() {}

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getRol() { return rol; }
    public void setRol(String rol) { this.rol = rol; }

    public String getEntidadesRestringidas() { return entidadesRestringidas; }
    public void setEntidadesRestringidas(String entidadesRestringidas) { this.entidadesRestringidas = entidadesRestringidas; }
}