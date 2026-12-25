// Move the graph at the top of the home page. Its points sway for a few seconds when the
// page opens, and whenever the mouse is near they sway again and make way for it.
//
// The swaying stops by itself because movement that goes on for more than five seconds
// needs a pause button (WCAG 2.2.2). Visitors who turn animations off see a still graph.
{
  const swaySeconds = 4.5; // when the page opens, including the time to come to rest
  const swaySize = 7; // the sizes here are in units of the drawing, which is 518 wide
  const reach = 130; // how near the mouse has to be to push a point
  const push = 34;

  const svg = document.querySelector(".graph-bold svg");
  const still = matchMedia("(prefers-reduced-motion: reduce)");

  const points = [...svg.querySelectorAll("circle")].map((circle, i) => ({
    circle, i,
    homeX: circle.cx.baseVal.value, homeY: circle.cy.baseVal.value,
    x: 0, y: 0, // how far the point is from home
  }));
  // The lines and triangles, as text and points: "M60 200L0 20z" is ["M", point, "L", point, "z"].
  const shapes = [...svg.querySelectorAll("path")].map((path) => ({
    path,
    parts: path.getAttribute("d").split(/(\d+ \d+)/).map((part) =>
      points.find((point) => `${point.homeX} ${point.homeY}` === part) ?? part),
  }));

  let mouse = null; // in units of the drawing, or null if it is not near
  let sway = 0; // from 0, at rest, to 1
  let start = 0;
  let last = 0;
  let frame = 0;

  const draw = () => {
    for (const { circle, homeX, homeY, x, y } of points) {
      circle.setAttribute("cx", homeX + x);
      circle.setAttribute("cy", homeY + y);
    }
    for (const { path, parts } of shapes) {
      path.setAttribute("d", parts.map((part) =>
        typeof part === "string" ? part : `${part.homeX + part.x} ${part.homeY + part.y}`).join(""));
    }
  };

  const step = (now) => {
    const seconds = Math.min((now - last) / 1000, 0.05);
    last = now;
    const swaying = mouse || now - start < (swaySeconds - 1.5) * 1000;
    sway += ((swaying ? 1 : 0) - sway) * (1 - Math.exp(-3 * seconds));

    let moving = swaying || sway > 0.01;
    for (const point of points) {
      const angle = now / 1000 * (1.1 + 0.13 * point.i) + 2.4 * point.i;
      let goalX = sway * swaySize * Math.cos(angle);
      let goalY = sway * swaySize * Math.sin(1.3 * angle);
      if (mouse) {
        const dx = point.homeX - mouse.x;
        const dy = point.homeY - mouse.y;
        const distance = Math.hypot(dx, dy) || 1;
        const strength = push * Math.max(0, 1 - distance / reach);
        goalX += dx / distance * strength;
        goalY += dy / distance * strength;
      }
      const pull = 1 - Math.exp(-7 * seconds);
      point.x += (goalX - point.x) * pull;
      point.y += (goalY - point.y) * pull;
      moving ||= Math.hypot(point.x, point.y) > 0.1;
    }
    if (!moving) for (const point of points) point.x = point.y = 0;
    draw();
    frame = moving ? requestAnimationFrame(step) : 0;
  };

  const move = () => {
    if (frame || still.matches) return;
    last = performance.now();
    frame = requestAnimationFrame(step);
  };

  addEventListener("pointermove", (event) => {
    if (event.pointerType !== "mouse") return;
    const box = svg.getBoundingClientRect();
    const view = svg.viewBox.baseVal;
    const scale = view.width / box.width;
    const x = (event.clientX - box.left) * scale + view.x;
    const y = (event.clientY - box.top) * scale + view.y;
    const near = x > view.x - reach && x < view.x + view.width + reach &&
      y > view.y - reach && y < view.y + view.height + reach;
    mouse = near ? { x, y } : null;
    if (mouse) move();
  }, { passive: true });
  document.documentElement.addEventListener("pointerleave", () => { mouse = null; });

  still.addEventListener("change", () => {
    if (!still.matches) return;
    cancelAnimationFrame(frame);
    frame = 0;
    for (const point of points) point.x = point.y = 0;
    draw();
  });

  start = performance.now();
  move();
}
