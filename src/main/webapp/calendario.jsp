<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Calendario de la Novena</title>

    <link rel="stylesheet" href="css/inicio.css">
    <link rel="stylesheet" href="css/menu.css">
    <link rel="stylesheet" href="css/calendario.css">
</head>

<body>

<div class="background-overlay"></div>
<div class="stars"></div>

<!-- MENÚ SUPERIOR -->
<div class="top-menu">
    <div class="title">🎄 Calendario de la Novena</div>

    <div class="menu-links">
        <a href="inicio.jsp">Inicio</a>
        <a href="calendario.jsp">Calendario</a>
        <a href="villancicos.jsp">Villancicos</a>
        <a href="mensaje.jsp">Mensajes</a>
        <a href="galeria.jsp">Galería</a>
    </div>
</div>

<div class="header-space"></div>

<!-- CALENDARIO -->
<div class="calendar-wrapper">
    <div class="calendar-title">Diciembre — Novena</div>

    <table class="calendar">
        <tr>
            <th>DO</th><th>LU</th><th>MA</th><th>MI</th><th>JU</th><th>VI</th><th>SA</th>
        </tr>

        <tr>
            <td></td><td>1</td><td>2</td><td>3</td><td>4</td><td>5</td><td>6</td>
        </tr>

        <tr>
            <td>7</td><td>8</td><td>9</td><td>10</td><td>11</td><td>12</td><td>13</td>
        </tr>

        <tr>
            <td>14</td>
            <td>15</td>
            <td class="novena"><a class="dia-link" href="#dia1">16</a></td>
            <td class="novena"><a class="dia-link" href="#dia2">17</a></td>
            <td class="novena"><a class="dia-link" href="#dia3">18</a></td>
            <td class="novena"><a class="dia-link" href="#dia4">19</a></td>
            <td class="novena"><a class="dia-link" href="#dia5">20</a></td>
        </tr>

        <tr>
            <td class="novena"><a class="dia-link" href="#dia6">21</a></td>
            <td class="novena"><a class="dia-link" href="#dia7">22</a></td>
            <td class="novena"><a class="dia-link" href="#dia8">23</a></td>
            <td class="novena"><a class="dia-link" href="#dia9">24</a></td>
            <td>25</td><td>26</td><td>27</td>
        </tr>

        <tr>
            <td>28</td><td>29</td><td>30</td><td>31</td><td></td><td></td><td></td>
        </tr>
    </table>
</div>

<!-- DÍA 1 -->
<div class="desc" id="dia1">
    <h3>Día 1 — 16 de diciembre</h3>
    <p>
        Iniciamos la Novena abriendo nuestro corazón a la llegada del Niño Jesús. 
        Es un día para disponernos espiritualmente, reconocer nuestras necesidades 
        y pedir la gracia de vivir esta preparación con fe, esperanza y amor.
    </p>
</div>

<!-- DÍA 2 -->
<div class="desc" id="dia2">
    <h3>Día 2 — 17 de diciembre</h3>
    <p>
        Contemplamos la humildad de María, quien aceptó con obediencia el plan de Dios. 
        Aprendemos de su ejemplo a confiar sin miedo, dejando que la voluntad divina 
        guíe nuestros pasos.
    </p>
</div>

<!-- DÍA 3 -->
<div class="desc" id="dia3">
    <h3>Día 3 — 18 de diciembre</h3>
    <p>
        José y María emprenden su viaje hacia Belén. Acompañamos su camino 
        recordando que, aun en las dificultades, Dios nunca abandona a quienes 
        ponen su confianza en Él.
    </p>
</div>

<!-- DÍA 4 -->
<div class="desc" id="dia4">
    <h3>Día 4 — 19 de diciembre</h3>
    <p>
        Meditamos sobre la luz divina que ilumina nuestra vida. 
        Esa misma luz que guio a María y José, hoy también desea iluminar 
        nuestro hogar, nuestras decisiones y nuestras relaciones.
    </p>
</div>

<!-- DÍA 5 -->
<div class="desc" id="dia5">
    <h3>Día 5 — 20 de diciembre</h3>
    <p>
        Preparamos nuestro corazón para recibir al Salvador. 
        Es un día para dejar atrás rencores, reconciliarnos y procurar que 
        Jesús encuentre en nosotros un hogar lleno de paz.
    </p>
</div>

<!-- DÍA 6 -->
<div class="desc" id="dia6">
    <h3>Día 6 — 21 de diciembre</h3>
    <p>
        Recordamos a los pastores, los primeros en recibir la buena noticia. 
        Su sencillez y alegría nos invitan a acoger el mensaje de Dios con el 
        corazón dispuesto, sin complicaciones ni dudas.
    </p>
</div>

<!-- DÍA 7 -->
<div class="desc" id="dia7">
    <h3>Día 7 — 22 de diciembre</h3>
    <p>
        Siguiendo la estrella, los Reyes Magos buscan con esperanza al Rey que nace. 
        Hoy pedimos la gracia de ser guiados también nosotros por la luz de la fe 
        en medio de nuestras búsquedas y desafíos.
    </p>
</div>

<!-- DÍA 8 -->
<div class="desc" id="dia8">
    <h3>Día 8 — 23 de diciembre</h3>
    <p>
        A un paso de la Navidad, reflexionamos sobre el amor infinito de Dios 
        manifestado en el Niño Jesús. Él viene a traer paz, gracia y misericordia 
        a todo aquel que lo recibe con sinceridad.
    </p>
</div>

<!-- DÍA 9 -->
<div class="desc" id="dia9">
    <h3>Día 9 — 24 de diciembre</h3>
    <p>
        Celebramos con alegría el nacimiento de Jesús. 
        Este día nos invita a vivir la unión familiar, a dar gracias por las bendiciones 
        recibidas y a renovar el compromiso de llevar la luz de Cristo a los demás.
    </p>
</div>


</body>
</html>
