<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
    import="java.sql.*, com.nacimiento.seguridad.Bitacora" %>

<%
    HttpSession sesion = request.getSession();
    if (sesion.getAttribute("usuario") == null || (Integer)sesion.getAttribute("perfil") != 1) {
        response.sendRedirect("../index.jsp?error=No autorizado");
        return;
    }

    // Registrar acceso a la bitácora
    int idUser = (Integer) sesion.getAttribute("id_usuario");
    Bitacora.registrar(idUser, "Ingresó a Bitácora");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Bitácora - Administrador</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/admin.css">
    <link rel="stylesheet" href="css/menua.css">
</head>

<body>

<div class="admin-container">


    <aside class="sidebar">

        <div class="sidebar-title">📜 Bitácora</div>

        <div class="sidebar-user">
            <strong>Usuario:</strong><br>
            <%= sesion.getAttribute("usuario") %>
        </div>

        <nav class="menu-nav">
            <a href="admin.jsp" class="menu-item">🏠 Panel Principal</a>
            <a href="administrar.jsp" class="menu-item">👥 Usuarios</a>
            <a href="bitacora.jsp" class="menu-item active">📜 Bitácora</a>
            <a href="cerrarSesion.jsp" class="menu-item" style="background:#7a0000;">🚪 Cerrar sesión</a>
        </nav>

    </aside>


    <main class="content">

        <h3 class="mb-4 fw-bold text-danger">Registros de Bitácora</h3>

        <table class="table table-striped table-hover shadow-sm admin-card">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Usuario</th>
                    <th>Acción</th>
                    <th>Descripción</th>
                    <th>Fecha</th>
                </tr>
            </thead>

            <tbody>
            <%
                ResultSet rs = Bitacora.obtenerBitacora();
                while (rs != null && rs.next()) {
            %>
                <tr>
                    <td><%= rs.getInt("id_bitacora") %></td>
                    <td><%= rs.getString("nombre") %></td>
                    <td>
                        <span class="badge bg-primary"><%= rs.getString("accion") %></span>
                    </td>
                    <td><%= rs.getString("descripcion") %></td>
                    <td><%= rs.getTimestamp("fecha") %></td>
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

