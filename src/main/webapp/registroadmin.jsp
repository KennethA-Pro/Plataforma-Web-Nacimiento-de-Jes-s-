<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="com.nacimiento.seguridad.Usuario" %>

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
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Registrar Usuario - Admin</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet" href="css/admin.css">
<link rel="stylesheet" href="css/menua.css">

<style>
/* TARJETA DE FORMULARIO */
.form-card {
    background: #fff;
    padding: 25px;
    border-radius: 18px;
    border: 3px solid #d4af37;
    box-shadow: 0 6px 20px rgba(0,0,0,0.25);
    max-width: 600px;
    margin: 20px auto;
}

.form-card h3 {
    text-align: center;
    font-weight: bold;
    color: #b30000;
    margin-bottom: 20px;
}

.btn-register {
    background: #b30000;
    border: 2px solid #d4af37;
    color: white;
    font-weight: bold;
}

.btn-register:hover {
    background: #7a0000;
    transform: scale(1.02);
}
</style>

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
            <a href="administrar.jsp" class="menu-item">👥 Usuarios</a>
            <a href="registroadmin.jsp" class="menu-item active">📝 Registrar</a>
            <a href="bitacora.jsp" class="menu-item">📜 Bitácora</a>
            <a href="cerrarSesion.jsp" class="menu-item" style="background:#7a0000;">🚪 Cerrar sesión</a>
        </nav>

    </aside>

    <!-- CONTENIDO -->
    <main class="content">

        <div class="form-card">
		    <h3>➕ Registrar Nuevo Usuario</h3>
		
		    <form action="guardarUsuario.jsp" method="POST">
		
		        <div class="mb-3">
		            <label class="form-label">Nombre completo:</label>
		            <input type="text" name="nombre" class="form-control" required maxlength="100">
		        </div>
		
		        <div class="mb-3">
		            <label class="form-label">Cédula:</label>
		            <input type="text" name="cedula" class="form-control" required maxlength="15">
		        </div>
		
		        <div class="mb-3">
		            <label class="form-label">Edad:</label>
		            <input type="number" name="edad" class="form-control" required min="1" max="120">
		        </div>
		
		        <div class="mb-3">
		            <label class="form-label">Correo:</label>
		            <input type="email" name="correo" class="form-control" required maxlength="120">
		        </div>
		
		        <div class="mb-3">
		            <label class="form-label">Contraseña:</label>
		            <input type="password" name="clave" class="form-control" required minlength="4">
		        </div>
		
		        <div class="mb-3">
		            <label class="form-label">Perfil:</label>
		            <select name="id_perfil" class="form-select" required>
		                <option value="1">Administrador</option>
		                <option value="2" selected>Estudiante</option>
		            </select>
		        </div>
		
		        <button type="submit" class="btn btn-register w-100">
		            ✔ Registrar Usuario
		        </button>
		
		    </form>
		</div>


    </main>

</div>

</body>
</html>
