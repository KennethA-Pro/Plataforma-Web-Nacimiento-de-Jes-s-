<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="com.nacimiento.seguridad.Usuario, com.nacimiento.seguridad.Bitacora, com.nacimiento.datos.Conexion, java.sql.*"
    session="true" %>

<%
    String correo = request.getParameter("correo");
    String clave = request.getParameter("clave");

    if (correo == null || clave == null || correo.isEmpty() || clave.isEmpty()) {
        response.sendRedirect("index.jsp?error=Debe ingresar usuario y contraseña");
        return;
    }

    Usuario user = new Usuario();
    Usuario logeado = user.verificarUsuario(correo, clave);

    if (logeado == null) {
        response.sendRedirect("index.jsp?error=Usuario o contraseña incorrectos");
        return;
    }

    session.setAttribute("usuario", logeado.getNombre());
    session.setAttribute("id_usuario", logeado.getId_usuario());
    session.setAttribute("perfil", logeado.getId_perfil());

    // ⭐ BITÁCORA
    Bitacora.registrar(
        logeado.getId_usuario(),
        "Inicio de sesión",
        "El usuario ingresó con el correo: " + correo
    );

    int perfil = logeado.getId_perfil();

    Conexion con = new Conexion();
    String sql = "SELECT p.url_pagina FROM tb_perfilpagina pp " +
                 "INNER JOIN tb_pagina p ON pp.id_pag = p.id_pag " +
                 "WHERE pp.id_per = " + perfil +
                 " LIMIT 1";

    ResultSet rs = con.Consulta(sql);

    if (rs.next()) {
        String pagina = rs.getString("url_pagina");
        response.sendRedirect(request.getContextPath() + "/" + pagina);

    } else {
        response.sendRedirect("index.jsp?error=Perfil sin página asignada");
    }

%>
