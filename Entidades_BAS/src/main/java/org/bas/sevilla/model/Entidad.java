package org.bas.sevilla.model;

public class Entidad {
    private String id;
    private String codigo;
    private String nombre;

    public Entidad() {}

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public String getCodigo() { return codigo; }
    public void setCodigo(String codigo) { this.codigo = codigo; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
}