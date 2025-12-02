<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registrar Usuario</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilo.css">
</head>

<body>

    <div class="background-overlay"></div>

    <div class="container d-flex justify-content-center align-items-center vh-100">
        <div class="login-box p-5">

            <h2 class="text-center mb-4 fw-bold text-white">Registro de Usuario</h2>

            <form action="guardarUsuario.jsp" method="POST">

			    <!-- PERFIL FIJO: Estudiante -->
			    <input type="hidden" name="id_perfil" value="2">
			
			    <div class="mb-3">
			        <label class="form-label text-white">Nombre completo</label>
			        <input type="text" class="form-control input-dark" name="nombre" required>
			    </div>
			
			    <div class="mb-3">
			        <label class="form-label text-white">Cédula</label>
			        <input type="text" class="form-control input-dark" name="cedula" minlength="10" maxlength="10" required>
			    </div>
			
			    <div class="mb-3">
			        <label class="form-label text-white">Edad</label>
			        <input type="number" class="form-control input-dark" name="edad" min="1" max="120" required>
			    </div>
			
			    <div class="mb-3">
			        <label class="form-label text-white">Correo electrónico</label>
			        <input type="email" class="form-control input-dark" name="correo" required>
			    </div>
			
			    <div class="mb-3">
			        <label class="form-label text-white">Contraseña</label>
			        <input type="password" class="form-control input-dark" name="clave" minlength="8" required>
			    </div>
			
			    <button class="btn btn-danger w-100 mt-3">Registrar</button>
			
			</form>


            <%
                String msg = request.getParameter("msg");
                if (msg != null) {
            %>
                <p class="text-warning text-center mt-3"><%= msg %></p>
            <%
                }
            %>

        </div>
    </div>

</body>
</html>
