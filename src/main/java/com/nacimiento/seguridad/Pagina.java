package com.nacimiento.seguridad;

import java.sql.ResultSet;
import java.sql.SQLException;
import com.nacimiento.datos.Conexion;

public class Pagina {

    public String mostrarMenu(int idPerfil) {

        StringBuilder menu = new StringBuilder();

        String sql =
            "SELECT pag.id_pag, pag.tipo_pagina, pag.url_pagina " +
            "FROM tb_pagina pag " +
            "INNER JOIN tb_perfilpagina pp ON pag.id_pag = pp.id_pag " +
            "WHERE pp.id_per = " + idPerfil + 
            " ORDER BY pag.id_pag ASC";

        Conexion con = new Conexion();
        ResultSet rs = null;

        try {
            rs = con.Consulta(sql);

            menu.append("<nav class='menu-nav'>");

            while (rs.next()) {
                String url = rs.getString("url_pagina");
                String nombre = rs.getString("tipo_pagina");

                // 🟢 VERSION ACCESIBLE: SIN ACCESSKEY
                menu.append("<a class='menu-item' href='")
                    .append(url)
                    .append("'>")
                    .append(nombre)
                    .append("</a>");
            }

            menu.append("</nav>");

        } catch (SQLException e) {
            System.out.println("Error generando menú dinámico: " + e.getMessage());
        }

        return menu.toString();
    }
}
