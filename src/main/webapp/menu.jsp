<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="com.nacimiento.seguridad.Pagina" %>

<%
    HttpSession sesion = request.getSession();
    String usuario;
    int perfil;

    // Validar sesión
    if (sesion.getAttribute("usuario") == null) {
        response.sendRedirect("index.jsp?error=Debe iniciar sesión primero");
        return;
    } else {
        usuario = (String) sesion.getAttribute("usuario");
        perfil = (Integer) sesion.getAttribute("perfil");
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Panel Principal</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Tu CSS personalizado -->
<link rel="stylesheet" href="css/admin.css">
<link rel="stylesheet" href="css/menu.css">

</head>

<body>

<div class="admin-container">

    <!-- ============================
         SIDEBAR DINÁMICO
    ============================ -->
    <aside class="sidebar">
        <h3 class="sidebar-title">✨ Menú Principal</h3>

        <p class="sidebar-user">👤 <%= usuario %></p>

        <%
            Pagina pag = new Pagina();
            String menu = pag.mostrarMenu(perfil);
            out.print(menu);
        %>
    </aside>

    <!-- ============================
         CONTENIDO
    ============================ -->
    <main class="content">

        <h2 class="mb-3 fw-bold">Bienvenido, <%= usuario %> 👋</h2>

        <%
            if (perfil == 1) {
        %>
            <p class="text-muted">Acceso: <b>Administrador</b></p>
        <%
            } else {
        %>
            <p class="text-muted">Acceso: <b>Estudiante</b></p>
        <%
            }
        %>

        <!-- TARJETA CENTRAL -->
        <div class="card shadow p-4 mt-4 border-0">
            <h4 class="text-primary">✨ Sistema Web del Nacimiento de Jesús</h4>
            <p class="mt-2">
                Usa el menú de la izquierda para acceder a las secciones disponibles según
                tu perfil. <br>
                Si eres estudiante, tienes acceso limitado.  
                Si eres administrador, puedes gestionar usuarios, páginas y más.
            </p>
        </div>

        <!-- TARJETAS ADICIONALES -->
        <div class="row mt-4">

            <div class="col-md-4">
                <div class="card shadow-sm p-3">
                    <h5>📄 Acceso rápido</h5>
                    <p>Navega entre las opciones usando el menú dinámico.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card shadow-sm p-3">
                    <h5>⚙ Sistema inteligente</h5>
                    <p>Las opciones cambian automáticamente según tu perfil.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card shadow-sm p-3">
                    <h5>🔐 Seguridad</h5>
                    <p>Las rutas están protegidas usando sesiones JSP.</p>
                </div>
            </div>

        </div>

    </main>

</div>

</body>
</html>
