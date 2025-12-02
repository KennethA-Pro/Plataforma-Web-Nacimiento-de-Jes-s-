<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Iniciar Sesión</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilo.css">
</head>

<body>

    <div class="background-overlay"></div>

    <!-- Región principal accesible -->
    <main class="container d-flex justify-content-center align-items-center vh-100" role="main">

        <div class="login-box p-5">

            <!-- H1 (corrección del error de encabezado) -->
            <h1 class="text-center mb-4 fw-bold text-white">Iniciar sesión</h1>

            <!-- FORMULARIO -->
            <form action="validarLogin.jsp" method="POST">

                <!-- CAMPO EMAIL -->
                <div class="mb-3">
                    <label for="correo" class="form-label text-white">Correo electrónico</label>
                    <input type="email" id="correo" class="form-control input-dark" name="correo" required>
                </div>

                <!-- CAMPO PASSWORD -->
                <div class="mb-3">
                    <label for="clave" class="form-label text-white">Contraseña</label>
                    <input type="password" id="clave" class="form-control input-dark" name="clave" required>
                </div>

                <button class="btn btn-danger w-100 mt-3">Ingresar</button>

            </form>

            <!-- ⭐ BOTÓN REGISTRAR USUARIO ⭐ -->
            <div class="mt-4 text-center">
                <a href="registro.jsp" class="btn btn-outline-light w-100 registrar-btn">
                    Crear una cuenta nueva
                </a>
            </div>

            <!-- ⭐ BOTÓN INVITADO ⭐ -->
            <div class="mt-3 text-center">
                <a href="invitado.jsp" class="btn btn-warning w-100" style="font-weight:bold;">
                    Entrar como Invitado 👤
                </a>
            </div>

            <!-- Mensaje de error -->
            <%
                String error = request.getParameter("error");
                if (error != null) {
            %>
                <p class="text-danger text-center mt-4" role="alert"><%= error %></p>
            <%
                }
            %>

        </div>

    </main>

</body>
</html>
