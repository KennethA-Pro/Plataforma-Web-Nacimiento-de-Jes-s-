<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="com.nacimiento.seguridad.Pagina" %>

<%
    HttpSession sesion = request.getSession();

    if (sesion.getAttribute("usuario") == null) {
        response.sendRedirect("../index.jsp?error=Debe iniciar sesión primero");
        return;
    }

    String usuario = (String) sesion.getAttribute("usuario");
    int perfil = (Integer) sesion.getAttribute("perfil");
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Inicio - Estudiante</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/inicio.css">
<link rel="stylesheet" href="css/menu.css">

</head>

<body>

<!-- CAPA OSCURA DEL FONDO -->
<div class="background-overlay"></div>

<!-- ESTRELLAS -->
<div class="stars"></div>

<!-- MENÚ SUPERIOR -->
<div class="top-menu">
    

    <div class="top-menu">
	    <div class="title">✨ Menú Principal</div>
	
	    <div class="menu-links">
	        <a href="inicio.jsp">Inicio</a>
	        <a href="calendario.jsp">Calendario</a>
	        <a href="villancicos.jsp">Villancicos</a>
	        <a href="mensaje.jsp">Mensajes</a>
	        <a href="galeria.jsp">Galería</a>
	        <a href="cerrarSesion.jsp">Cerrar Sesion</a>
	    </div>
	</div>
</div>

<!-- ESPACIO PARA QUE EL MENÚ NO TAPE EL CONTENIDO -->
<div class="header-space"></div>

<!-- 🌟 CONTENIDO GENERAL -->
<div class="container mt-4">

	<div class="hero-spacing" aria-hidden="true"></div>

	<div class="hero text-center mb-4">
	    <h1 class="fw-bold text-light hero-text-overlay">
	        🎄 Bienvenido, <%= usuario %> 🎄
	    </h1>
	
	    <h2 class="text-light hero-text-overlay">
	        Un lugar especial para celebrar el nacimiento de Jesús
	    </h2>
	</div>

	
	<div class="hero-spacing" aria-hidden="true"></div>
 <!-- ===================== HISTORIA ===================== -->
            <div class="card-section">
                <h2 class="section-title">✨ Historia del Nacimiento de Jesús</h2>
                <img src="imagen/nav.jpg"
	             class="image-frame"
	             alt="Representación del nacimiento de Jesús">

                <p class="section-text">
			        Hace más de dos mil años, en un pequeño y tranquilo pueblo llamado <strong>Belén</strong>, 
			        ocurrió un acontecimiento que cambiaría para siempre la historia de la humanidad.  
			        Pero esta historia no comienza en Belén… sino en Nazaret, donde vivía una joven llamada <strong>María</strong>.
			    </p>
			
			    <p class="section-text">
			        Un día, el ángel <strong>Gabriel</strong> se apareció ante María y le dijo:
			        <em>“No temas, porque has hallado gracia ante Dios. Concebirás y darás a luz un hijo, y le pondrás el nombre JESÚS.”</em>
			        Ella, humilde y obediente, aceptó la voluntad divina.
			    </p>
			
			    <p class="section-text">
			        Su esposo, <strong>José</strong>, también recibió en sueños un mensaje del cielo, donde se le reveló que
			        el niño que María esperaba venía del Espíritu Santo. Con fe, José cuidó de María y se prepararon para aquel
			        milagro que cambiararía al mundo.
			    </p>
			
			    <p class="section-text">
			        Por orden del emperador romano, todos debían empadronarse en su lugar de origen.  
			        Por eso, José y María emprendieron un largo viaje desde Nazaret hasta Belén.  
			        El camino fue difícil: colinas, desiertos, multitud de personas…  
			        Y María estaba por dar a luz.
			    </p>
			
			    <p class="section-text">
			        Al llegar a Belén, todas las posadas estaban llenas.  
			        Las puertas se cerraban una tras otra, hasta que un amable posadero les ofreció un humilde <strong>establo</strong>
			        donde pasar la noche. Fue allí, rodeada de animales y bajo la luz de una estrella brillante, donde María
			        dio a luz al <strong>Hijo de Dios</strong>.
			    </p>
			
			    <p class="section-text text-center fst-italic">
			        “Hoy, en la ciudad de David, ha nacido el Salvador, que es Cristo el Señor.”
			    </p>
			
			    <p class="section-text">
			        Aquella noche, unos pastores que cuidaban sus ovejas fueron sorprendidos por un coro de ángeles que cantaban:
			        <em>“Gloria a Dios en las alturas, y en la tierra paz a los hombres de buena voluntad.”</em>
			        Llenos de alegría, corrieron al establo y se convirtieron en los primeros en adorar al pequeño Jesús.
			    </p>
			
			    <p class="section-text">
			        Desde tierras lejanas, tres sabios conocidos como los <strong>Reyes Magos</strong> siguieron una estrella especial
			        que anunciaba el nacimiento del Rey de los Judíos. Al llegar, ofrecieron tres regalos cargados de significado:
			    </p>
			
			    <ul class="section-text">
			        <li><strong>Oro</strong>: símbolo de realeza.</li>
			        <li><strong>Incienso</strong>: símbolo de divinidad.</li>
			        <li><strong>Mirra</strong>: símbolo de sacrificio y humanidad.</li>
			    </ul>
			
			    <p class="section-text">
			        Sin embargo, la historia no termina ahí. El rey Herodes, temiendo la llegada de un nuevo rey, ordenó perseguir
			        al niño. José recibió en sueños una advertencia del ángel y rápidamente tomó a María y al pequeño Jesús para
			        huir hacia <strong>Egipto</strong>.
			    </p>
			
			    <p class="section-text">
			        Después de la muerte de Herodes, la familia regresó a Israel y se estableció en Nazaret, donde Jesús creció
			        lleno de sabiduría y gracia, preparándose para su misión divina.
			    </p>
                <img src="imagen/jerusalen.jpg"
		             class="image-3d"
		             alt="Ilustración de Jerusalén en tiempos bíblicos">
            </div>


    <!-- ===================== MAPA ===================== -->
    <div class="card-section">
        <h2 class="section-title">🗺️ Mapa Navideño Interactivo</h2>

        <iframe 
            src="https://www.google.com/maps/d/u/0/embed?mid=1DL8dkdMkrYKamGFi8uCTcA5X-S3juFM&ehbc=2E312F" 
            width="100%" height="480"
            style="border:0; border-radius: 15px;">
        </iframe>
    </div>

    

    <!-- ===================== MENSAJES ===================== -->
    <div class="card-section">
        <h2 class="section-title">💌 Enviar Mensaje Navideño</h2>
        
        <form action="guardarMensaje.jsp" method="POST">
		    <label for="mensaje" class="form-label">
		        ✏️ Escribe tu mensaje navideño
		    </label>
		    
		    <textarea id="mensaje"
		              name="mensaje"
		              class="form-control"
		              rows="4"
		              required
		              aria-required="true"></textarea>
		
		    <button class="btn-christmas mt-3">
		        🎅 Enviar Mensaje
		    </button>
		</form>

    </div>

    <!-- ===================== INTERACTIVO ===================== -->
    <div class="card-section text-center">
        <h2 class="section-title">⭐ Zona Interactiva</h2>

        <img id="vela" src="imagen/velaoff.jpg" width="170">
        <button class="btn-christmas mt-3" onclick="encenderVela()">🕯️ Encender Vela</button>
    </div>

</div>

<footer class="footer text-center mt-4 mb-4">
    © 2025 - Celebración del Nacimiento de Jesús ✨
</footer>


<!-- ========== SCRIPTS AL FINAL (CORRECTO) ========== -->
<script src="js/estrella.js"></script>

<div id="mensaje-accesible" aria-live="polite" class="visually-hidden"></div>

<script>
function encenderVela() {
    const vela = document.getElementById("vela");
    vela.src = "imagen/velaon.gif";
    vela.alt = "Vela encendida";  
}
</script>

</body>
</html>
