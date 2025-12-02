<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" 
    import="com.nacimiento.seguridad.MensajeNavidad" 
    session="true" %>

<%
    // Verificar sesión
    HttpSession sesion = request.getSession();
    if (sesion.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp?error=Debe iniciar sesión primero");
        return;
    }

    int id_usuario = (Integer) sesion.getAttribute("id_usuario");
    String mensajeTexto = request.getParameter("mensaje");

    if (mensajeTexto == null || mensajeTexto.trim().isEmpty()) {
        response.sendRedirect("inicio.jsp?msg=Mensaje vacío");
        return;
    }

    // Crear objeto y guardar
    MensajeNavidad m = new MensajeNavidad();
    m.setId_usuario(id_usuario);
    m.setMensaje(mensajeTexto);

    boolean guardado = m.guardarMensaje();

    if (guardado) {
        response.sendRedirect("inicio.jsp?msg=Mensaje enviado correctamente");
    } else {
        response.sendRedirect("inicio.jsp?msg=Error al guardar mensaje");
    }
%>
