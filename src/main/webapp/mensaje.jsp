<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.nacimiento.seguridad.MensajeNavidad" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Mensajes Navideños</title>

    <link rel="stylesheet" href="css/inicio.css">
    <link rel="stylesheet" href="css/menu.css">

    <style>
        /* TARJETA DE MENSAJES */
        .msg-card {
            background: rgba(255,255,255,0.92);
            border: 3px solid #d4af37;
            border-radius: 18px;
            padding: 20px;
            margin-bottom: 22px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.45);
        }

        .msg-user {
            font-size: 20px;
            font-weight: bold;
            color: #a00000;
        }

        .msg-text {
            font-size: 18px;
            margin-top: 10px;
        }

        .msg-date {
            text-align: right;
            font-size: 14px;
            margin-top: 12px;
            color: #555;
            font-style: italic;
        }

        .no-msg {
            text-align: center;
            font-size: 20px;
            color: white;
            font-weight: bold;
            background: rgba(0,0,0,0.4);
            padding: 20px;
            border-radius: 12px;
        }
    </style>
</head>

<body>

<div class="background-overlay"></div>
<div class="stars"></div>

<!-- MENÚ SUPERIOR -->
<div class="top-menu">
    <div class="title">🎁 Mensajes Navideños</div>

    <div class="menu-links">
        <a href="inicio.jsp">Inicio</a>
        <a href="calendario.jsp">Calendario</a>
        <a href="villancicos.jsp">Villancicos</a>
        <a href="mensaje.jsp">Mensajes</a>
        <a href="galeria.jsp">Galería</a>
    </div>
</div>

<div class="header-space"></div>

<!-- CONTENIDO -->
<div class="card-section">
    <h2 class="section-title">💌 Mensajes de la Comunidad</h2>
    <p class="section-text">
        Aquí puedes leer los mensajes navideños enviados por los usuarios.
    </p>

    <%
        ResultSet rs = MensajeNavidad.listarMensajes();
        boolean hayMensajes = false;

        while (rs != null && rs.next()) {
            hayMensajes = true;
    %>

    <!-- TARJETA DE CADA MENSAJE -->
    <div class="msg-card">
        <div class="msg-user">👤 Usuario: <%= rs.getString("nombre") %></div>
        <div class="msg-text">✨ <%= rs.getString("mensaje") %></div>
        <div class="msg-date">📅 <%= rs.getTimestamp("fecha") %></div>
    </div>

    <% } %>

    <% if (!hayMensajes) { %>
        <p class="no-msg">✨ Aún no hay mensajes navideños. ¡Sé el primero en escribir uno! 🎄</p>
    <% } %>

</div>

</body>
</html>
