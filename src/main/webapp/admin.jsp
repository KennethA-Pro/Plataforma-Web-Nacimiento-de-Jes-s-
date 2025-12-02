<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="com.nacimiento.seguridad.Pagina" %>

<%
    HttpSession sesion = request.getSession();
    String usuario;
    int perfil;

    // Validación de sesión
    if (sesion.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp?error=Debe iniciar sesión primero");
        return;
    } else {
        usuario = (String) sesion.getAttribute("usuario");
        perfil = (Integer) sesion.getAttribute("perfil");

        // Solo ADMIN (perfil = 1)
        if (perfil != 1) {
            response.sendRedirect("index.jsp?error=Acceso denegado");
            return;
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Panel de Administración</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Tus CSS personalizados -->
<link rel="stylesheet" href="css/admin.css">
<link rel="stylesheet" href="css/menua.css">

</head>

<body>

<div class="admin-container">

    <!-- ============================
         SIDEBAR (MENÚ DINÁMICO)
    ============================ -->
    <aside class="sidebar">
        <h3 class="sidebar-title">⭐ Panel Admin</h3>

        <p class="sidebar-user">👤 <%= usuario %></p>

        <%
            Pagina pag = new Pagina();
            String menu = pag.mostrarMenu(perfil);
            out.print(menu);
        %>
    </aside>

    <!-- ============================
          CONTENIDO PRINCIPAL
    ============================ -->
    <main class="content">

        <h2 class="fw-bold">Bienvenido Administrador 👋</h2>
        <p class="text-muted">Gestión del sistema del Nacimiento de Jesús</p>

        <div class="row mt-4">

            <!-- Gestión de Usuarios -->
            <div class="col-md-4">
                <div class="card shadow-sm admin-card p-3">
                    <h5>👥 Usuarios</h5>
                    <p>Registrar, editar, eliminar y ver usuarios del sistema.</p>
                    <a href="administrar.jsp" class="btn btn-primary">Administrar</a>
                </div>
            </div>

            <!-- Configurar Páginas -->
            <div class="col-md-4">
                <div class="card shadow-sm admin-card p-3">
                    <h5>📄 Páginas por perfil</h5>
                    <p>Configura qué páginas puede ver cada usuario.</p>
                    <a href="inicio.jsp" class="btn btn-success">Configurar</a>
                </div>
            </div>

            <!-- Bitácora -->
            <div class="col-md-4">
                <div class="card shadow-sm admin-card p-3">
                    <h5>📝 Bitácora del sistema</h5>
                    <p>Consulta acciones realizadas por los usuarios.</p>
                    <a href="bitacora.jsp" class="btn btn-warning">Ver bitácora</a>
                </div>
            </div>

        </div>

        <div class="card shadow p-4 mt-4">
            <h4 class="text-primary">ℹ Información</h4>
            <p>
                Este panel te permite controlar completamente el sistema:
            </p>
            <ul>
                <li>Gestión de usuarios</li>
                <li>Asignación de páginas por perfil</li>
                <li>Monitoreo de bitácora</li>
                <li>Seguridad y control de accesos</li>
            </ul>
        </div>

    </main>
</div>

</body>
</html>
