<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="com.nacimiento.seguridad.Usuario, com.nacimiento.seguridad.Bitacora" %>

<%
    HttpSession sesion = request.getSession();

    // Validación de sesión
    if (sesion.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp?error=Debe iniciar sesión primero");
        return;
    }

    int perfil = (Integer) sesion.getAttribute("perfil");
    if (perfil != 1) {
        response.sendRedirect("../index.jsp?error=Acceso denegado");
        return;
    }

    // Validar ID recibido
    String idStr = request.getParameter("id");
    if (idStr == null) {
        response.sendRedirect("administrar.jsp?error=ID no válido");
        return;
    }

    int id = Integer.parseInt(idStr);

    Usuario u = new Usuario();
    Usuario user = u.obtenerUsuarioPorId(id);

    if (user == null) {
        response.sendRedirect("administrar.jsp?error=Usuario no encontrado");
        return;
    }

    // Para imprimir mensajes
    String mensaje = "";

    // ----------------------------
    //   SI EL FORMULARIO ES POST
    // ----------------------------
    if ("POST".equalsIgnoreCase(request.getMethod())) {

        int id_usuario = Integer.parseInt(request.getParameter("id_usuario"));
        String nombre2 = request.getParameter("nombre");
        String cedula2 = request.getParameter("cedula");
        int edad2 = Integer.parseInt(request.getParameter("edad"));
        String correo2 = request.getParameter("correo");
        String clave2 = request.getParameter("clave");
        boolean estado2 = Boolean.parseBoolean(request.getParameter("estado"));

        Usuario uu = new Usuario();
        uu.setId_usuario(id_usuario);
        uu.setNombre(nombre2);
        uu.setCedula(cedula2);
        uu.setEdad(edad2);
        uu.setCorreo(correo2);
        uu.setClave(clave2);
        uu.setId_perfil(2); // SIEMPRE estudiante
        uu.setEstado(estado2);

        boolean result = uu.actualizarUsuario();

        if (result) {

            // ⭐ REGISTRAR EN BITÁCORA ⭐
            Bitacora.registrar(
                (Integer) sesion.getAttribute("id_usuario"),
                "Editar usuario",
                "Se editó al usuario con ID: " + id_usuario
            );

            mensaje = "<div class='alert alert-success mt-3'>✔ Cambios guardados exitosamente</div>";
            user = uu; // Actualizar datos en el formulario

        } else {
            mensaje = "<div class='alert alert-danger mt-3'>❌ Error al guardar los cambios</div>";
        }
    }

%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Editar Usuario</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="../css/admin.css">

</head>
<body style="background:#ffe5e5;">

<header class="p-3 mb-4" style="background:#ffcccc; border-bottom:2px solid #b30000;">
    <h2 class="fw-bold text-dark">✏ Editar Usuario</h2>
    <p class="text-dark">Modifica los datos del usuario seleccionado</p>

    <nav>
        <a href="admin.jsp" class="btn btn-outline-dark btn-sm">🏠 Panel Principal</a>
        <a href="administrar.jsp" class="btn btn-outline-dark btn-sm">👥 Usuarios</a>
        <a href="bitacora.jsp" class="btn btn-outline-dark btn-sm">📜 Bitácora</a>
        <a href="cerrarSesion.jsp" class="btn btn-danger btn-sm">🚪 Cerrar sesión</a>
    </nav>
</header>

<div class="container">

    <div class="content p-4 bg-white shadow rounded">

        <h3 class="fw-bold mb-4 text-danger">Editar Datos del Usuario</h3>

        <!-- MENSAJE -->
        <%= mensaje %>

        <!-- FORMULARIO -->
        <form method="POST" class="card shadow p-4">

            <input type="hidden" name="id_usuario" value="<%= user.getId_usuario() %>">

            <div class="row mb-3">
                <div class="col-md-6">
                    <label class="form-label fw-bold">Nombre Completo</label>
                    <input type="text" name="nombre" class="form-control"
                           value="<%= user.getNombre() %>" required>
                </div>

                <div class="col-md-6">
                    <label class="form-label fw-bold">Cédula</label>
                    <input type="text" name="cedula" class="form-control"
                           minlength="10" maxlength="10"
                           value="<%= user.getCedula() %>" required>
                </div>
            </div>

            <div class="row mb-3">
                <div class="col-md-4">
                    <label class="form-label fw-bold">Edad</label>
                    <input type="number" name="edad" class="form-control"
                           min="1" max="120"
                           value="<%= user.getEdad() %>" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-bold">Correo</label>
                    <input type="email" name="correo" class="form-control"
                           value="<%= user.getCorreo() %>" required>
                </div>

                <div class="col-md-4">
                    <label class="form-label fw-bold">Contraseña</label>
                    <input type="password" name="clave" class="form-control"
                           value="<%= user.getClave() %>" minlength="8" required>
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-bold">Estado</label>
                <select name="estado" class="form-select" required>
                    <option value="true"  <%= user.isEstado() ? "selected" : "" %>>Activo</option>
                    <option value="false" <%= !user.isEstado() ? "selected" : "" %>>Bloqueado</option>
                </select>
            </div>

            <div class="d-flex justify-content-between mt-4">
                <a href="administrar.jsp" class="btn btn-secondary">⬅ Volver</a>
                <button type="submit" class="btn btn-primary">💾 Guardar Cambios</button>
            </div>

        </form>
    </div>
</div>

</body>
</html>
