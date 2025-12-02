document.addEventListener("DOMContentLoaded", () => {

    const contenedor = document.querySelector(".stars");
    const total = 40;

    for (let i = 0; i < total; i++) {

        const rand = Math.random() < 0.5 ? "star-shape" : "snow-shape";
        const el = document.createElement("div");

        el.classList.add(rand);

        el.style.left = Math.random() * 100 + "%";
        el.style.top  = "-10vh";
        el.style.animation = "caer 6s linear infinite";
        el.style.animationDelay = (Math.random() * 6) + "s";

        // Accesibilidad (WAVE lo ignora)
        el.setAttribute("aria-hidden", "true");
        el.setAttribute("role", "presentation");

        contenedor.appendChild(el);
    }
});
