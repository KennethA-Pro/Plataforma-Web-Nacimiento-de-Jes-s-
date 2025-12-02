package com.nacimiento.seguridad;

import java.sql.ResultSet;
import com.nacimiento.datos.Conexion;

public class Bitacora {

    // Registrar acción simple
    public static void registrar(int idUsuario, String accion) {
        registrar(idUsuario, accion, "");
    }

    // Registrar acción con descripción
    public static void registrar(int idUsuario, String accion, String descripcion) {
        try {
            descripcion = (descripcion == null) ? "" : descripcion;

            Conexion con = new Conexion();
            String sql = "INSERT INTO bitacora(id_usuario, accion, descripcion, fecha) "
                       + "VALUES(" + idUsuario + ", '" + accion + "', '" + descripcion + "', NOW())";

            con.Ejecutar(sql);

        } catch (Exception e) {
            System.out.println("❌ Error registrando en bitácora: " + e.getMessage());
        }
    }

    // Obtener todos los registros
    public static ResultSet obtenerBitacora() {
        try {
            Conexion con = new Conexion();
            String sql =
                "SELECT b.id_bitacora, u.nombre, b.accion, b.descripcion, b.fecha " +
                "FROM bitacora b INNER JOIN usuario u ON b.id_usuario = u.id_usuario " +
                "ORDER BY b.fecha DESC";
            return con.Consulta(sql);

        } catch (Exception e) {
            System.out.println("❌ Error obteniendo bitácora: " + e.getMessage());
            return null;
        }
    }
}
