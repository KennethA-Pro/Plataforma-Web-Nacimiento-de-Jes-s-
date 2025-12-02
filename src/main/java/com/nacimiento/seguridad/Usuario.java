package com.nacimiento.seguridad;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;	

import com.nacimiento.datos.Conexion;

public class Usuario {

    private int id_usuario;
    private String nombre;
    private String cedula;
    private int edad;
    private String correo;
    private String clave;
    private int id_perfil;
    private boolean estado;

    // Constructor vacío
    public Usuario() { }

    // Constructor completo
    public Usuario(int id, String nombre, String cedula, int edad, String correo, String clave, int id_perfil, boolean estado) {
        this.id_usuario = id;
        this.nombre = nombre;
        this.cedula = cedula;
        this.edad = edad;
        this.correo = correo;
        this.clave = clave;
        this.id_perfil = id_perfil;
        this.estado = estado;
    }

    // =========================================
    // GETTERS Y SETTERS
    // =========================================

    public int getId_usuario() { return id_usuario; }
    public void setId_usuario(int id_usuario) { this.id_usuario = id_usuario; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getCedula() { return cedula; }
    public void setCedula(String cedula) { this.cedula = cedula; }

    public int getEdad() { return edad; }
    public void setEdad(int edad) { this.edad = edad; }

    public String getCorreo() { return correo; }
    public void setCorreo(String correo) { this.correo = correo; }

    public String getClave() { return clave; }
    public void setClave(String clave) { this.clave = clave; }

    public int getId_perfil() { return id_perfil; }
    public void setId_perfil(int id_perfil) { this.id_perfil = id_perfil; }

    public boolean isEstado() { return estado; }
    public void setEstado(boolean estado) { this.estado = estado; }


    // ==================================================
    // MÉTODO: GUARDAR USUARIO (INSERT)
    // SIEMPRE CREA COMO ESTUDIANTE = id_perfil = 2
    // ==================================================
    public boolean guardarUsuario() {
        Conexion con = new Conexion();

        String sql = "INSERT INTO usuario(nombre, cedula, edad, correo, clave, id_perfil, estado) VALUES ("
                   + "'" + nombre + "', "
                   + "'" + cedula + "', "
                   + edad + ", "
                   + "'" + correo + "', "
                   + "'" + clave + "', "
                   + id_perfil + ", "
                   + "TRUE)";

        return con.Ejecutar(sql) > 0;
    }


    // ==================================================
    // MÉTODO: LISTAR USUARIOS
    // ==================================================
    public List<Usuario> listarUsuarios() {
        List<Usuario> lista = new ArrayList<>();
        Conexion con = new Conexion();

        String sql = "SELECT * FROM usuario ORDER BY id_usuario ASC";

        try {
            ResultSet rs = con.Consulta(sql);
            while (rs.next()) {
                Usuario u = new Usuario(
                    rs.getInt("id_usuario"),
                    rs.getString("nombre"),
                    rs.getString("cedula"),
                    rs.getInt("edad"),
                    rs.getString("correo"),
                    rs.getString("clave"),
                    rs.getInt("id_perfil"),
                    rs.getBoolean("estado")
                );
                lista.add(u);
            }
        } catch (Exception e) {
            System.out.println("Error listarUsuarios(): " + e.getMessage());
        }

        return lista;
    }


    // ==================================================
    // MÉTODO: OBTENER USUARIO POR ID
    // ==================================================
    public Usuario obtenerUsuarioPorId(int id) {
        Conexion con = new Conexion();
        Usuario u = null;
        String sql = "SELECT * FROM usuario WHERE id_usuario = " + id;

        try {
            ResultSet rs = con.Consulta(sql);
            if (rs.next()) {
                u = new Usuario(
                    rs.getInt("id_usuario"),
                    rs.getString("nombre"),
                    rs.getString("cedula"),
                    rs.getInt("edad"),
                    rs.getString("correo"),
                    rs.getString("clave"),
                    rs.getInt("id_perfil"),
                    rs.getBoolean("estado")
                );
            }
        } catch (Exception e) {
            System.out.println("Error obtenerUsuarioPorId(): " + e.getMessage());
        }

        return u;
    }


    // ==================================================
    // MÉTODO: ACTUALIZAR USUARIO
    // (EL PERFIL NO SE MODIFICA AQUÍ)
    // ==================================================
    public boolean actualizarUsuario() {
        Conexion con = new Conexion();
        String sql =
            "UPDATE usuario SET nombre='" + nombre +
            "', cedula='" + cedula +
            "', edad=" + edad +
            ", correo='" + correo +
            "', clave='" + clave +
            "', estado=" + estado +
            " WHERE id_usuario=" + id_usuario;

        return con.Ejecutar(sql) > 0;
    }


    // ==================================================
    // MÉTODO: ELIMINAR USUARIO
    // ==================================================
    public boolean eliminarUsuario(int id) {
        Conexion con = new Conexion();
        String sql = "DELETE FROM usuario WHERE id_usuario=" + id;
        return con.Ejecutar(sql) > 0;
    }


    // ==================================================
    // MÉTODO: VERIFICAR USUARIO (LOGIN)
    // ==================================================
    public Usuario verificarUsuario(String correo, String clave) {
        Conexion con = new Conexion();
        Usuario u = null;

        String sql = "SELECT * FROM usuario WHERE correo='" + correo +
                     "' AND clave='" + clave + "' AND estado = TRUE";

        try {
            ResultSet rs = con.Consulta(sql);
            if (rs.next()) {
                u = new Usuario(
                    rs.getInt("id_usuario"),
                    rs.getString("nombre"),
                    rs.getString("cedula"),
                    rs.getInt("edad"),
                    rs.getString("correo"),
                    rs.getString("clave"),
                    rs.getInt("id_perfil"),
                    rs.getBoolean("estado")
                );
            }
        } catch (Exception e) {
            System.out.println("Error verificarUsuario(): " + e.getMessage());
        }

        return u;
    }

    public void registrarBitacora(int idUsuario, String accion, String descripcion) {
        Conexion con = new Conexion();
        String sql = "INSERT INTO bitacora(id_usuario, accion, descripcion) VALUES(" +
                     idUsuario + ", '" + accion + "', '" + descripcion + "')";
        con.Ejecutar(sql);
    }

}
