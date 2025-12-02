<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="com.nacimiento.seguridad.Usuario, java.util.*" %>

<%
    HttpSession sesion = request.getSession();

    if (sesion.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp?error=Debe iniciar sesión primero");
        return;
    }

    int perfil = (Integer) sesion.getAttribute("perfil");
    if (perfil != 1) {
        response.sendRedirect("../index.jsp?error=Acceso denegado");
        return;
    }

    // =============================
    //  ELIMINAR USUARIO SI LLEGA ?del=ID
    // =============================
    if (request.getParameter("del") != null) {

        try {
            int idEliminar = Integer.parseInt(request.getParameter("del"));

            Usuario eliminar = new Usuario();
            boolean ok = eliminar.eliminarUsuario(idEliminar);

            if (ok) {
                response.sendRedirect("administrar.jsp?msg=eliminado");
                return;
            } else {
                response.sendRedirect("administrar.jsp?error=noElimino");
                return;
            }

        } catch (Exception e) {
            response.sendRedirect("administrar.jsp?error=incorrecto");
            return;
        }
    }

    // === LISTAR USUARIOS ===
    Usuario u = new Usuario();
    List<Usuario> lista = u.listarUsuarios();
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Administrar Usuarios</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet" href="css/admin.css">
<link rel="stylesheet" href="css/menua.css">

</head>

<body>

<div class="admin-container">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <div class="sidebar-title">⭐ Administrador</div>

        <div class="sidebar-user">
            <strong>Usuario:</strong><br>
            <%= sesion.getAttribute("usuario") %>
        </div>

        <nav class="menu-nav">
            <a href="admin.jsp" class="menu-item">🏠 Panel Principal</a>
            <a href="administrar.jsp" class="menu-item active">👥 Usuarios</a>
            <a href="bitacora.jsp" class="menu-item">📜 Bitácora</a>
            <a href="cerrarSesion.jsp" class="menu-item" style="background:#7a0000;">🚪 Cerrar sesión</a>
        </nav>

    </aside>

    <!-- CONTENIDO -->
    <main class="content">

        <%-- MENSAJES --%>
        <% if (request.getParameter("msg") != null && request.getParameter("msg").equals("eliminado")) { %>
            <div class="alert alert-success">Usuario eliminado correctamente.</div>
        <% } %>

        <% if (request.getParameter("error") != null && request.getParameter("error").equals("noElimino")) { %>
            <div class="alert alert-danger">No se pudo eliminar el usuario.</div>
        <% } %>

        <% if (request.getParameter("error") != null && request.getParameter("error").equals("incorrecto")) { %>
            <div class="alert alert-danger">ID inválido o error inesperado.</div>
        <% } %>

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="fw-bold text-danger">Administrar Usuarios</h2>
            <a href="registroadmin.jsp" class="btn btn-success">➕ Registrar Usuario</a>
        </div>

        <!-- TABLA DE USUARIOS -->
        <table class="table table-striped table-hover shadow admin-card">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Cédula</th>
                    <th>Edad</th>
                    <th>Correo</th>
                    <th>Perfil</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>

            <tbody>
            <%
                for (Usuario us : lista) {
            %>
                <tr>
                    <td><%= us.getId_usuario() %></td>
                    <td><%= us.getNombre() %></td>
                    <td><%= us.getCedula() %></td>
                    <td><%= us.getEdad() %></td>
                    <td><%= us.getCorreo() %></td>

                    <td>
                        <span class="badge bg-primary">
                            <%= (us.getId_perfil() == 1) ? "Admin" : "Estudiante" %>
                        </span>
                    </td>

                    <td>
                        <span class="badge <%= us.isEstado() ? "bg-success" : "bg-danger" %>">
                            <%= us.isEstado() ? "Activo" : "Bloqueado" %>
                        </span>
                    </td>

                    <td>
                        <a href="editUser.jsp?id=<%= us.getId_usuario() %>" class="btn btn-warning btn-sm">✏ Editar</a>

                        <a href="administrar.jsp?del=<%= us.getId_usuario() %>"
                           onclick="return confirm('¿Seguro que deseas eliminar este usuario?');"
                           class="btn btn-danger btn-sm">
                           🗑 Eliminar
                        </a>
                    </td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>

    </main>

</div>

</body>
</html>
