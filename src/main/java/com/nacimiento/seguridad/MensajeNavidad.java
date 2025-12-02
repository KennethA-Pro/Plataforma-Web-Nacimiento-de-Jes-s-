package com.nacimiento.seguridad;

import java.sql.*;
import com.nacimiento.datos.Conexion;

public class MensajeNavidad {

    private int id_mensaje;
    private int id_usuario;
    private String mensaje;
    private Timestamp fecha;

    // Constructor vacío
    public MensajeNavidad() {}

    // Constructor completo
    public MensajeNavidad(int id_mensaje, int id_usuario, String mensaje, Timestamp fecha) {
        this.id_mensaje = id_mensaje;
        this.id_usuario = id_usuario;
        this.mensaje = mensaje;
        this.fecha = fecha;
    }

    // Getters y Setters
    public int getId_mensaje() { return id_mensaje; }
    public void setId_mensaje(int id_mensaje) { this.id_mensaje = id_mensaje; }

    public int getId_usuario() { return id_usuario; }
    public void setId_usuario(int id_usuario) { this.id_usuario = id_usuario; }

    public String getMensaje() { return mensaje; }
    public void setMensaje(String mensaje) { this.mensaje = mensaje; }

    public Timestamp getFecha() { return fecha; }
    public void setFecha(Timestamp fecha) { this.fecha = fecha; }

    // ========================================================
    //   MÉTODO PARA GUARDAR EL MENSAJE
    // ========================================================
    public boolean guardarMensaje() {
        Conexion con = new Conexion();

        String sql = "INSERT INTO mensaje_navidad(id_usuario, mensaje, fecha) "
                   + "VALUES(" + id_usuario + ", '" + mensaje + "', NOW())";

        try {
            return con.Ejecutar(sql) > 0;

        } catch (Exception e) {
            System.out.println("❌ Error al guardar mensaje: " + e.getMessage());
            return false;
        }
    }
    
		 // ========================================================
		//  MÉTODO PARA LISTAR TODOS LOS MENSAJES
		//========================================================
		public static ResultSet listarMensajes() {
		 Conexion con = new Conexion();
		 String sql =
		     "SELECT m.id_mensaje, m.mensaje, m.fecha, u.nombre " +
		     "FROM mensaje_navidad m " +
		     "INNER JOIN usuario u ON m.id_usuario = u.id_usuario " +
		     "ORDER BY m.fecha DESC";
		
		 return con.Consulta(sql);
		}
		


}
