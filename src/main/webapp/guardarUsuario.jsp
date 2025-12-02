<%@ page import="com.nacimiento.seguridad.Usuario" %>

<%
    request.setCharacterEncoding("UTF-8");

    String nombre = request.getParameter("nombre");
    String cedula = request.getParameter("cedula");
    String edad = request.getParameter("edad");
    String correo = request.getParameter("correo");
    String clave = request.getParameter("clave");
    String id_perfil = request.getParameter("id_perfil");

    Usuario u = new Usuario();

    u.setNombre(nombre);
    u.setCedula(cedula);
    u.setEdad(Integer.parseInt(edad));
    u.setCorreo(correo);
    u.setClave(clave);
    u.setId_perfil(Integer.parseInt(id_perfil));
    u.setEstado(true);  // SIEMPRE ACTIVO

    if (u.guardarUsuario()) {
        response.sendRedirect(request.getContextPath() + "/index.jsp?msg=Registrado");
    } else {
        response.sendRedirect(request.getContextPath() + "/registro.jsp?msg=Error al registrar");
    }
%>
