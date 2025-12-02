<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Galería Navideña</title>

    <link rel="stylesheet" href="css/inicio.css">
    <link rel="stylesheet" href="css/menu.css">
    <link rel="stylesheet" href="css/galeria.css">

    <script type="module"
        src="https://ajax.googleapis.com/ajax/libs/model-viewer/3.3.0/model-viewer.min.js">
    </script>
</head>

<body>

<!-- Fondo -->
<div class="background-overlay"></div>
<div class="stars" id="stars"></div>

<!-- MENÚ -->
<div class="top-menu">
    <h1 class="title">🖼️ Galería Navideña</h1>
    <nav class="menu-links">
        <a href="inicio.jsp">Inicio</a>
        <a href="calendario.jsp">Calendario</a>
        <a href="villancicos.jsp">Villancicos</a>
        <a href="mensaje.jsp">Mensajes</a>
        <a href="galeria.jsp">Galería</a>
    </nav>
</div>

<div class="header-space"></div>

<!-- CONTENIDO PRINCIPAL -->
<div class="card-section">
    <h2 class="section-title">✨ Galería Navideña</h2>
    <p class="section-text">
        Una colección especial de imágenes y modelos 3D que representan la magia de la Navidad.
        Haz clic en una imagen para ampliarla.
    </p>

    <div class="gallery-grid">

        <!-- IMAGEN 1 -->
        <div class="gallery-card">
            <img src="imagen/n1.jpg"
                 alt="Nacimiento tradicional con figuras"
                 tabindex="0"
                 onclick="abrirLightbox(this.src)"
                 onkeypress="if(event.key==='Enter'){abrirLightbox(this.src);}">
            <h3 class="gallery-label">Nacimiento Tradicional</h3>
        </div>

        <!-- IMAGEN 2 -->
        <div class="gallery-card">
            <img src="imagen/n2.jpg"
                 alt="Belén iluminado en escena navideña"
                 tabindex="0"
                 onclick="abrirLightbox(this.src)"
                 onkeypress="if(event.key==='Enter'){abrirLightbox(this.src);}">
            <h3 class="gallery-label">Belén Iluminado</h3>
        </div>

        <!-- IMAGEN 3 -->
        <div class="gallery-card">
            <img src="imagen/n3.jpg"
                 alt="Portal navideño con figuras del nacimiento"
                 tabindex="0"
                 onclick="abrirLightbox(this.src)"
                 onkeypress="if(event.key==='Enter'){abrirLightbox(this.src);}">
            <h3 class="gallery-label">Portal Navideño</h3>
        </div>

        <!-- MODELO 3D 1 -->
        <div class="gallery-card">
            <model-viewer src="imagen3D/arbol.glb"
                alt="Modelo 3D de árbol navideño"
                camera-controls auto-rotate interaction-prompt="none">
            </model-viewer>
            <h3 class="gallery-label">Árbol Navideño 3D</h3>
        </div>

        <!-- MODELO 3D 2 -->
        <div class="gallery-card">
            <model-viewer src="imagen3D/casa.glb"
                alt="Modelo 3D de casa navideña"
                camera-controls auto-rotate interaction-prompt="none">
            </model-viewer>
            <h3 class="gallery-label">Casa Navideña 3D</h3>
        </div>

        <!-- MODELO 3D 3 -->
        <div class="gallery-card">
            <model-viewer src="imagen3D/regalo.glb"
                alt="Modelo 3D de regalo navideño"
                camera-controls auto-rotate interaction-prompt="none">
            </model-viewer>
            <h3 class="gallery-label">Regalo 3D</h3>
        </div>

    </div>
</div>

<!-- LIGHTBOX -->
<div id="lightbox" class="lightbox-overlay" onclick="cerrarLightbox()">
    <img id="lightbox-img" src="" alt="Imagen ampliada">
</div>

<script>
function abrirLightbox(src) {
    document.getElementById("lightbox-img").src = src;
    document.getElementById("lightbox").style.display = "flex";
}
function cerrarLightbox() {
    document.getElementById("lightbox").style.display = "none";
}
</script>

</body>
</html>
