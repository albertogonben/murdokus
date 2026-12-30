const text = {
  es: {
    mockup: "Mockup conceptual", title: "Mesa de investigación", case: "El último brindis · Material de muestra",
    pc: "PC", android: "Android horizontal", inventory: "Inventario", known: "Soportes disponibles",
    overlay: "Tarjetas de consulta", compare: "Registro de entrega", impression: "Bloc de notas",
    tools: "Herramientas", result: "Lectura instrumental", pending: "Lectura pendiente",
    working: "En curso", paused: "En pausa", read: "Lectura disponible",
    pause: "Pausar", resume: "Reanudar", kept: "Avance conservado en esta sesión",
    overlayGuide: "Alinea las marcas del soporte y de la plantilla virtual.",
    overlayHint: "Arrastra la plantilla o ajústala con los botones. Puedes cambiar su orientación.",
    support: "Soporte", cardA: "Tarjeta A", cardB: "Tarjeta B", mask: "Plantilla virtual",
    concealed: "Ventana de lectura", left: "Izquierda", right: "Derecha",
    up: "Arriba", down: "Abajo", turn: "Girar 180°", verify: "Comprobar",
    unaligned: "Las marcas aún no coinciden. Ajusta la posición o la orientación.",
    compareGuide: "Contrasta dos versiones y marca los campos que cambian.",
    compareHint: "Selecciona un campo en cualquiera de las versiones. La ampliación se aplica a ambas.",
    original: "Versión A", revised: "Versión B", time: "Hora de entrega",
    location: "Zona de depósito", listed: "Referencia", placeA: "Armario 02", placeB: "Armario 04",
    expand: "Ampliar 125 %", fit: "Volver al 100 %", verifyFields: "Comprobar campos",
    compareError: "Revisa los campos marcados. Compara los valores de ambas versiones.",
    compareResult: "Hora de entrega: 17:20 → 17:45. Zona de depósito: armario 02 → armario 04.",
    impressionGuide: "Sombrea virtualmente ambas zonas para recuperar la marca.",
    impressionHint: "Pasa el puntero por las zonas o usa los botones de sombreado. Cuenta la cobertura.",
    top: "Superior", bottom: "Inferior", shadeTop: "Sombrear zona superior",
    shadeBottom: "Sombrear zona inferior", virtual: "Sombreado virtual",
    origin: "Fuente", marks: "Marca de muestra",
  },
  en: {
    mockup: "Concept mockup", title: "Investigation desk", case: "The Last Toast · Sample material",
    pc: "PC", android: "Android landscape", inventory: "Inventory", known: "Available items",
    overlay: "Reference cards", compare: "Delivery record", impression: "Notepad",
    tools: "Tools", result: "Instrument reading", pending: "Reading pending",
    working: "In progress", paused: "Paused", read: "Reading available",
    pause: "Pause", resume: "Resume", kept: "Progress kept in this session",
    overlayGuide: "Align the marks on the card and the virtual template.",
    overlayHint: "Drag the template or adjust it with the buttons. You can change its orientation.",
    support: "Card", cardA: "Card A", cardB: "Card B", mask: "Virtual template",
    concealed: "Reading window", left: "Left", right: "Right",
    up: "Up", down: "Down", turn: "Rotate 180°", verify: "Check alignment",
    unaligned: "The marks do not line up yet. Adjust the position or orientation.",
    compareGuide: "Compare two versions and mark the fields that changed.",
    compareHint: "Select a field in either version. Magnification applies to both.",
    original: "Version A", revised: "Version B", time: "Delivery time",
    location: "Storage area", listed: "Reference", placeA: "Cabinet 02", placeB: "Cabinet 04",
    expand: "Zoom to 125%", fit: "Back to 100%", verifyFields: "Check fields",
    compareError: "Review the marked fields. Compare the values in both versions.",
    compareResult: "Delivery time: 17:20 → 17:45. Storage area: cabinet 02 → cabinet 04.",
    impressionGuide: "Shade both regions on screen to recover the mark.",
    impressionHint: "Pass the pointer over the regions or use the shading buttons. Coverage is what counts.",
    top: "Upper", bottom: "Lower", shadeTop: "Shade upper region",
    shadeBottom: "Shade lower region", virtual: "Virtual shading",
    origin: "Source", marks: "Sample mark",
  },
};

const tools = ["overlay", "compare", "impression"];
const params = new URLSearchParams(location.search);
let tool = tools.includes(params.get("tool")) ? params.get("tool") : "overlay";
let mode = params.get("view") === "android" || (params.get("view") !== "pc" && innerWidth <= 1000)
  ? "android" : "pc";
let language = params.get("lang") === "en" ? "en" : "es";
let support = "cardA";
const phases = Object.fromEntries(tools.map(key => [key, { paused: false, warning: "" }]));
const cards = {
  cardA: { x: 1, y: -1, angle: 180, revealed: false, reading: ["ROBLE · 12", "OAK · 12"] },
  cardB: { x: -1, y: 1, angle: 180, revealed: false, reading: ["NOGAL · 04", "WALNUT · 04"] },
};
const comparison = { fields: new Set(), zoom: 100, revealed: false };
const impression = { top: new Set(), bottom: new Set(), revealed: false };
const regionSize = 12;
const threshold = Math.ceil(regionSize * 0.85);
const offsetStep = 12;
const app = document.querySelector("#mockup");
const t = key => text[language][key];
const localized = values => values[language === "es" ? 0 : 1];
const pressed = value => String(Boolean(value));
const disabled = value => value ? " disabled" : "";
const aligned = card => card.x === 0 && card.y === 0 && card.angle === 0;
const percent = region => Math.round(impression[region].size / regionSize * 100);
const resolved = key => ({ overlay: cards[support].revealed, compare: comparison.revealed, impression: impression.revealed })[key];
const stateName = key => t(phases[key].paused ? "paused" : resolved(key) ? "read" : "working");
const transform = card => `--dx:${card.x * offsetStep}px; --dy:${card.y * offsetStep}px; --angle:${card.angle}deg`;

function button(key, action, label, options = "") {
  return `<button type="button" data-key="${key}" data-action="${action}"${options}>${label}</button>`;
}

function chooser(value, action, entries) {
  return entries.map(key => button(`${action}-${key}`, `${action}:${key}`, t(key),
    ` aria-pressed="${pressed(key === value)}"`)).join("");
}

function header() {
  return `<header>
    <div class="preview">
      <div><span class="brand">Murdokus</span><span class="muted">${t("mockup")}</span></div>
      <div class="toolbar">
        ${chooser(mode, "mode", ["pc", "android"])}
        ${["es", "en"].map(lang => button(`lang-${lang}`, `lang:${lang}`, lang.toUpperCase(),
          ` aria-pressed="${pressed(language === lang)}"`)).join("")}
      </div>
    </div>
    <div class="masthead">
      <div><h1>${t("title")}</h1><p class="muted">${t("case")}</p></div>
    </div>
  </header>`;
}

function inventory() {
  return `<nav class="inventory" aria-label="${t("inventory")}">
    <div class="panel-title"><h2>${t("inventory")}</h2><span class="muted">${t("known")}</span></div>
    <div class="items">${tools.map(key => button(`tool-${key}`, `tool:${key}`,
      `<span class="doc-icon" aria-hidden="true"></span><span><strong>${t(key)}</strong><small>${stateName(key)}</small></span>`,
      ` class="artifact" aria-pressed="${pressed(key === tool)}"`)).join("")}</div>
  </nav>`;
}

function overlayStage() {
  const card = cards[support];
  return `<figure class="sheet paper" aria-label="${t(support)}">
      <div class="sheethead"><strong>${t(support)}</strong><span>REF / ${support === "cardA" ? "A" : "B"}</span></div>
      <div class="rules" aria-hidden="true"></div>
      <div class="registration" aria-hidden="true"><span>·</span><span>·</span></div>
      <div class="mask${aligned(card) ? " aligned" : ""}${card.revealed ? " read" : ""}"
        aria-label="${t("mask")}" style="${transform(card)}">
        <div class="window">${card.revealed ? localized(card.reading) : t("concealed")}</div>
      </div>
    </figure>`;
}

function compareStage() {
  const values = [["17:20", t("placeA"), "CE-031"], ["17:45", t("placeB"), "CE-031"]];
  const fields = ["time", "location", "listed"];
  return `<div class="compare" data-zoom="${comparison.zoom}">
    ${values.map((row, version) => `<section class="version paper">
      <h3>${t(version === 0 ? "original" : "revised")}</h3>
      ${fields.map((field, index) => button(`field-${version}-${field}`, `field:${field}`,
        `<span>${t(field)}</span><strong class="tabular">${row[index]}</strong>`,
        ` class="field" aria-pressed="${pressed(comparison.fields.has(field))}"${disabled(phases.compare.paused || comparison.revealed)}`)).join("")}
    </section>`).join("")}
  </div>`;
}

function impressionStage() {
  return `<div class="bloc paper">
    <div class="sheethead"><strong>${t("impression")}</strong><span>${t("virtual")}</span></div>
    ${["top", "bottom"].map(region => `<figure class="region">
      <figcaption><span>${t(region)}</span><strong class="tabular" data-progress="${region}">${percent(region)} %</strong></figcaption>
      <div class="surface" data-region="${region}" aria-hidden="true">
        ${Array.from({ length: regionSize }, (_, index) =>
          `<span class="swatch${impression[region].has(index) ? " shaded" : ""}" data-index="${index}"></span>`).join("")}
      </div>
    </figure>`).join("")}
  </div>`;
}

function workspace() {
  const stage = { overlay: overlayStage, compare: compareStage, impression: impressionStage }[tool];
  const paused = phases[tool].paused;
  return `<section class="workspace" aria-labelledby="workspace-title">
    <header class="workspace-header">
      <div><h2 id="workspace-title">${t(tool)}</h2><p class="muted">${t(tool + "Guide")}</p></div>
      ${button("pause", "pause", t(paused ? "resume" : "pause"))}
    </header>
    <div class="stage${paused ? " is-paused" : ""}">
      ${stage()}${paused ? `<p class="paused">${t("paused")} · ${t("kept")}</p>` : ""}
    </div>
  </section>`;
}

function overlayControls(lock) {
  const directions = { left: "←", up: "↑", down: "↓", right: "→" };
  return `<label class="muted">${t("support")} <select data-key="support" data-support>
    ${Object.keys(cards).map(key => `<option value="${key}"${key === support ? " selected" : ""}>${t(key)}</option>`).join("")}
  </select></label>
  <div class="tool-buttons">
    ${Object.entries(directions).map(([key, arrow]) => button(key, `move:${key}`, mode === "android" ? arrow : t(key),
      ` class="direction" aria-label="${t(key)}"${disabled(lock)}`)).join("")}
    ${button("turn", "turn", t("turn"), disabled(lock))}
  </div>
  ${button("verify", "verify", t("verify"), ' class="primary"' + disabled(lock))}`;
}

function compareControls(lock) {
  return button("zoom", "zoom", t(comparison.zoom === 100 ? "expand" : "fit"), disabled(phases.compare.paused)) +
    button("verify", "verify", t("verifyFields"), ' class="primary"' + disabled(lock));
}

function impressionControls(lock) {
  return `<div class="tool-buttons region-actions">
    ${button("shade-top", "shade:top", t("shadeTop"), disabled(lock))}
    ${button("shade-bottom", "shade:bottom", t("shadeBottom"), disabled(lock))}
  </div>`;
}

function result() {
  const sources = { overlay: `${t("overlay")} · ${t(support)}`, compare: t("compare"), impression: t("impression") };
  let reading = "";
  if (resolved(tool)) {
    reading = { overlay: localized(cards[support].reading), compare: t("compareResult"),
      impression: localized(["ESTANTE · 04", "SHELF · 04"]) }[tool];
  }
  const warning = phases[tool].warning;
  return `<section class="result" aria-live="polite">
    <strong>${t("result")}</strong>
    <p class="outcome">${reading || t("pending")}</p>
    ${warning ? `<p class="feedback">${t(warning)}</p>` : ""}
    <p class="muted">${t("origin")} · ${sources[tool]}</p>
  </section>`;
}

function rail() {
  const paused = phases[tool].paused;
  const controls = { overlay: overlayControls, compare: compareControls, impression: impressionControls }[tool];
  return `<aside class="rail" aria-label="${t("tools")}">
    <div class="rail-title"><h2>${t("tools")}</h2><span class="muted">${stateName(tool)}</span></div>
    <p class="hint">${t(tool + "Hint")}</p>
    <div class="instrument">${controls(paused || resolved(tool))}</div>
    ${result()}
  </aside>`;
}

function render() {
  const key = document.activeElement?.dataset.key;
  const previous = app.querySelector(".rail");
  document.documentElement.lang = language;
  app.className = `site ${mode === "android" ? "mobile" : "desktop"}`;
  app.innerHTML = header() + `<div class="layout">${inventory()}${workspace()}${rail()}</div>`;
  app.querySelector(".rail").scrollTop = previous?.scrollTop ?? 0;
  if (key) app.querySelector(`[data-key="${key}"]`)?.focus({ preventScroll: true });
}

function showReading() {
  const panel = app.querySelector(".rail");
  const reading = panel.querySelector(".result");
  panel.scrollTop += Math.max(0, reading.getBoundingClientRect().bottom - panel.getBoundingClientRect().bottom + 7);
}

function move(dx, dy) {
  const card = cards[support];
  card.x = Math.min(3, Math.max(-3, card.x + dx));
  card.y = Math.min(3, Math.max(-3, card.y + dy));
}

function checkReading() {
  if (tool === "overlay") {
    if (aligned(cards[support])) cards[support].revealed = true;
    else phases.overlay.warning = "unaligned";
  } else if (tool === "compare") {
    if (comparison.fields.size === 2 && comparison.fields.has("time") && comparison.fields.has("location")) {
      comparison.revealed = true;
    } else phases.compare.warning = "compareError";
  }
}

function checkCoverage() {
  impression.revealed = impression.top.size >= threshold && impression.bottom.size >= threshold;
}

app.addEventListener("click", event => {
  const control = event.target.closest("[data-action]");
  if (!control || control.disabled) return;
  const [action, value] = control.dataset.action.split(":");
  const readBefore = resolved(tool);
  phases[tool].warning = "";
  switch (action) {
    case "mode": mode = value; break;
    case "lang": language = value; break;
    case "tool": tool = value; break;
    case "pause": phases[tool].paused = !phases[tool].paused; break;
    case "move": move(...{ left: [-1, 0], right: [1, 0], up: [0, -1], down: [0, 1] }[value]); break;
    case "turn": cards[support].angle = cards[support].angle === 180 ? 0 : 180; break;
    case "field":
      if (comparison.fields.has(value)) comparison.fields.delete(value);
      else comparison.fields.add(value);
      break;
    case "zoom": comparison.zoom = comparison.zoom === 100 ? 125 : 100; break;
    case "verify": checkReading(); break;
    case "shade":
      for (let index = 0; index < regionSize; index++) impression[value].add(index);
      checkCoverage();
      break;
  }
  render();
  if ((action === "verify" || action === "shade") && !readBefore && resolved(tool)) showReading();
});

app.addEventListener("change", event => {
  if (event.target.matches("[data-support]")) {
    support = event.target.value;
    phases.overlay.warning = "";
    render();
  }
});

let pointer = null;

function shadeAt(x, y) {
  const square = document.elementFromPoint(x, y)?.closest(".swatch");
  if (!square) return;
  const region = square.closest(".surface").dataset.region;
  impression[region].add(Number(square.dataset.index));
  square.classList.add("shaded");
  app.querySelector(`[data-progress="${region}"]`).textContent = `${percent(region)} %`;
}

app.addEventListener("pointerdown", event => {
  if (pointer || event.button !== 0 || phases[tool].paused || resolved(tool)) return;
  const mask = event.target.closest(".mask");
  const surface = event.target.closest(".surface");
  if (mask && tool === "overlay") {
    const card = cards[support];
    pointer = { id: event.pointerId, mask, x: event.clientX, y: event.clientY, baseX: card.x, baseY: card.y };
    mask.setPointerCapture(event.pointerId);
  } else if (surface && tool === "impression") {
    pointer = { id: event.pointerId, surface };
    surface.setPointerCapture(event.pointerId);
    shadeAt(event.clientX, event.clientY);
  }
});

app.addEventListener("pointermove", event => {
  if (pointer?.id !== event.pointerId) return;
  if (pointer.mask) {
    const card = cards[support];
    card.x = pointer.baseX;
    card.y = pointer.baseY;
    move(Math.round((event.clientX - pointer.x) / offsetStep), Math.round((event.clientY - pointer.y) / offsetStep));
    pointer.mask.style.cssText = transform(card);
  } else {
    shadeAt(event.clientX, event.clientY);
    const before = impression.revealed;
    checkCoverage();
    if (!before && impression.revealed) {
      // Emitir la lectura al alcanzar el umbral, sin esperar al final del gesto.
      pointer.surface.releasePointerCapture(pointer.id);
      pointer = null;
      render();
      showReading();
    }
  }
});

function release(event) {
  if (pointer?.id !== event.pointerId) return;
  const readBefore = resolved(tool);
  if (pointer.surface) checkCoverage();
  pointer = null;
  phases[tool].warning = "";
  render();
  if (!readBefore && resolved(tool)) showReading();
}

app.addEventListener("pointerup", release);
app.addEventListener("pointercancel", release);
render();
