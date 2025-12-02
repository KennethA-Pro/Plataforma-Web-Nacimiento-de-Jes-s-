<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>

<%
    // Asignamos un usuario ficticio invitado
    session.setAttribute("usuario", "Invitado");
    session.setAttribute("perfil", 0); // perfil 0 = invitado
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Invitado - Bienvenido</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/inicio.css">

</head>

<body>

<!-- HERO -->
<div class="hero text-center">
    <h1 class="fw-bold">🎄 Bienvenido Invitado 🎄</h1>
    <h4>Explora la historia del nacimiento de Jesús</h4>
</div>

<div class="container mt-4">

    <div class="alert alert-warning text-center">
        Modo Invitado: Solo lectura. No puede interactuar con las funciones del sistema.
    </div>

    <!-- SECCIÓN HISTORIA -->
    <div class="card-section">
        <h2 class="section-title">✨ Historia del Nacimiento de Jesús</h2>

        <img src="imagen/nav.jpg" class="image-frame">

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

        <img src="imagen/jerusalen.jpg" class="image-3d">
    </div>

    <!-- SECCIÓN MAPA -->
    <div class="card-section">
        <h2 class="section-title">🗺️ Mapa Navideño Interactivo</h2>
        <div class="map-container">
            <iframe 
                src="https://www.google.com/maps/d/u/0/embed?mid=1DL8dkdMkrYKamGFi8uCTcA5X-S3juFM&ehbc=2E312F"
                width="100%" height="480"
                style="border:0; border-radius: 15px; box-shadow: 0 4px 10px rgba(0,0,0,0.3);">
            </iframe>
        </div>
    </div>

    <!-- SECCIÓN GALERÍA -->
    <div class="card-section">
        <h2 class="section-title">🖼️ Galería Navideña</h2>

        <div class="gallery-container">
                    <img src="imagen/n1.jpg" class="gallery-img">
                    <img src="imagen/n2.jpg" class="gallery-img">
                    <img src="imagen/n3.jpg" class="gallery-img">
        </div>

        <p class="text-center text-muted mt-3">Solo lectura — invitados no pueden subir imágenes.</p>
    </div>

</div>

<footer>
    © 2025 - Modo Invitado ❄️
</footer>

</body>
</html>
