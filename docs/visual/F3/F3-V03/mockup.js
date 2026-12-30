// Geometría pública de mis001_candidate_9x9.json (R03).
const footprints = [
  ["A1",0,0,"Z08","free"],
  ["A2",0,1,"Z08","free"],
  ["A3",0,2,"Z08","free"],
  ["A4",0,3,"Z07","free"],
  ["A5",0,4,"Z07","free"],
  ["A6",0,5,"Z07","free"],
  ["A7",0,6,"Z02","free"],
  ["A8",0,7,"Z02","free"],
  ["A9",0,8,"Z02","free"],
  ["B1",1,0,"Z08","free"],
  ["B2",1,1,"Z08","blocked"],
  ["B3",1,2,"Z08","free"],
  ["B4",1,3,"Z07","free"],
  ["B5",1,4,"Z07","free"],
  ["B6",1,5,"Z07","free"],
  ["B7",1,6,"Z02","free"],
  ["B8",1,7,"Z02","free"],
  ["B9",1,8,"Z02","free"],
  ["C1",2,0,"Z08","free"],
  ["C2",2,1,"Z08","free"],
  ["C3",2,2,"Z08","free"],
  ["C4",2,3,"Z07","free"],
  ["C5",2,4,"Z07","free"],
  ["C6",2,5,"Z07","free"],
  ["C7",2,6,"Z02","free"],
  ["C8",2,7,"Z02","free"],
  ["C9",2,8,"Z02","free"],
  ["D1",3,0,"Z01","free"],
  ["D2",3,1,"Z01","free"],
  ["D3",3,2,"Z01","free"],
  ["D4",3,3,"Z03","free"],
  ["D5",3,4,"Z03","free"],
  ["D6",3,5,"Z03","free"],
  ["D7",3,6,"Z02","free"],
  ["D8",3,7,"Z02","free"],
  ["D9",3,8,"Z02","free"],
  ["E1",4,0,"Z01","free"],
  ["E2",4,1,"Z01","free"],
  ["E3",4,2,"Z01","free"],
  ["E4",4,3,"Z03","free"],
  ["E5",4,4,"Z03","passage"],
  ["E6",4,5,"Z03","free"],
  ["E7",4,6,"Z02","free"],
  ["E8",4,7,"Z02","free"],
  ["E9",4,8,"Z02","free"],
  ["F1",5,0,"Z01","free"],
  ["F2",5,1,"Z01","free"],
  ["F3",5,2,"Z01","free"],
  ["F4",5,3,"Z03","free"],
  ["F5",5,4,"Z03","free"],
  ["F6",5,5,"Z03","free"],
  ["F7",5,6,"Z02","free"],
  ["F8",5,7,"Z02","free"],
  ["F9",5,8,"Z02","free"],
  ["G1",6,0,"Z04","free"],
  ["G2",6,1,"Z04","free"],
  ["G3",6,2,"Z04","free"],
  ["G4",6,3,"Z05","free"],
  ["G5",6,4,"Z05","free"],
  ["G6",6,5,"Z05","free"],
  ["G7",6,6,"Z06","free"],
  ["G8",6,7,"Z06","free"],
  ["G9",6,8,"Z06","free"],
  ["H1",7,0,"Z04","free"],
  ["H2",7,1,"Z04","free"],
  ["H3",7,2,"Z04","free"],
  ["H4",7,3,"Z05","free"],
  ["H5",7,4,"Z05","free"],
  ["H6",7,5,"Z05","free"],
  ["H7",7,6,"Z06","free"],
  ["H8",7,7,"Z06","blocked"],
  ["H9",7,8,"Z06","free"],
  ["I1",8,0,"Z04","free"],
  ["I2",8,1,"Z04","free"],
  ["I3",8,2,"Z04","free"],
  ["I4",8,3,"Z05","free"],
  ["I5",8,4,"Z05","free"],
  ["I6",8,5,"Z05","free"],
  ["I7",8,6,"Z06","free"],
  ["I8",8,7,"Z06","free"],
  ["I9",8,8,"Z06","free"],
];
const boundaries = [
  ["A3","A4","wall"],
  ["A6","A7","wall"],
  ["B3","B4","door"],
  ["B6","B7","wall"],
  ["C1","D1","wall"],
  ["C2","D2","wall"],
  ["C3","C4","wall"],
  ["C3","D3","wall"],
  ["C4","D4","wall"],
  ["C5","D5","door"],
  ["C6","C7","wall"],
  ["C6","D6","wall"],
  ["D3","D4","wall"],
  ["D6","D7","wall"],
  ["E3","E4","door"],
  ["E6","E7","door"],
  ["F1","G1","wall"],
  ["F2","G2","door"],
  ["F3","F4","wall"],
  ["F3","G3","wall"],
  ["F4","G4","wall"],
  ["F5","G5","door"],
  ["F6","F7","wall"],
  ["F6","G6","wall"],
  ["F7","G7","wall"],
  ["F8","G8","wall"],
  ["F9","G9","wall"],
  ["G3","G4","wall"],
  ["G6","G7","wall"],
  ["H3","H4","door"],
  ["H6","H7","door"],
  ["I3","I4","wall"],
  ["I6","I7","wall"],
];

const ui = {
  es: {
    mockup: "Mockup conceptual", title: "Finca Valdés", case: "El último brindis · Exploración",
    pc: "PC", android: "Android horizontal", plan: "Plano", room: "Estancia",
    floor: "Planta única", rooms: "Estancias", current: "Estancia seleccionada",
    details: "Puntos de inspección", pointHint: "Selecciona un punto en la vista o en esta lista.",
    inspect: "Inspeccionar", sample: "Vista ambiental provisional", inspected: "Inspección de muestra",
    exits: "Conexiones directas", mapHint: "Selecciona una estancia para abrir su vista.",
    entry: "Entrada exterior", wall: "Pared", door: "Puerta", blocked: "Obstáculo", passage: "Solo paso",
    legend: "Leyenda del plano", publicPlan: "Plano público de la finca",
  },
  en: {
    mockup: "Concept mockup", title: "Finca Valdés", case: "The Last Toast · Exploration",
    pc: "PC", android: "Android landscape", plan: "Floor plan", room: "Room",
    floor: "Single floor", rooms: "Rooms", current: "Selected room",
    details: "Inspection points", pointHint: "Select a point in the view or in this list.",
    inspect: "Inspect", sample: "Provisional room view", inspected: "Sample inspection",
    exits: "Direct connections", mapHint: "Select a room to open its view.",
    entry: "Exterior entrance", wall: "Wall", door: "Door", blocked: "Obstacle", passage: "Passage only",
    legend: "Floor plan legend", publicPlan: "Public estate plan",
  },
};

const rooms = {
  Z08: {
    names: ["Jardín", "Garden"], center: [1.5, 2.43], paper: "#e0e1ce", outdoor: true,
    colors: ["#314952", "#395157", "#777561", "#5a5141"], shapes: ["path", "bench"],
    points: [
      { names: ["Sendero", "Path"], at: [35, 67], descriptions: ["El sendero comunica la zona del banco con el acceso a la terraza.", "The path connects the bench area with the terrace entrance."] },
      { names: ["Banco", "Bench"], at: [68, 61], descriptions: ["Banco bajo orientado al sendero.", "A low bench facing the path."] },
    ],
  },
  Z07: {
    names: ["Terraza", "Terrace"], center: [4.5, 1.5], paper: "#e9e1d0", outdoor: true,
    colors: ["#354752", "#4d5852", "#a48d6d", "#715644"], shapes: ["table", "bench"],
    points: [
      { names: ["Mesa exterior", "Outdoor table"], at: [35, 58], descriptions: ["Superficie de la mesa junto a la zona de paso.", "Tabletop beside the walkway."] },
      { names: ["Barandilla", "Railing"], at: [78, 42], descriptions: ["El borde de la terraza mira hacia el jardín.", "The terrace edge faces the garden."] },
    ],
  },
  Z02: {
    names: ["Despacho", "Study"], center: [7.5, 2.5], paper: "#eee1ce",
    colors: ["#564434", "#725a44", "#9d7657", "#684930"], shapes: ["desk", "cabinet"],
    points: [
      { names: ["Escritorio", "Desk"], at: [37, 57], descriptions: ["Mesa de trabajo con tablero de madera oscura.", "A writing desk with a dark wooden top."] },
      { names: ["Archivador", "Filing cabinet"], at: [73, 52], descriptions: ["Mueble auxiliar junto al escritorio.", "A cabinet next to the desk."] },
    ],
  },
  Z01: {
    names: ["Biblioteca", "Library"], center: [1.5, 4.5], paper: "#eadbc6",
    colors: ["#544334", "#7d6346", "#a48264", "#64513d"], shapes: ["shelves", "chair"],
    points: [
      { names: ["Estantería", "Bookshelf"], at: [30, 43], descriptions: ["Estantería de madera con varios niveles a lo largo de la pared.", "A wooden bookshelf with several shelves along the wall."] },
      { names: ["Sillón", "Armchair"], at: [71, 61], descriptions: ["Sillón bajo situado junto a la ventana.", "A low armchair by the window."] },
    ],
  },
  Z03: {
    names: ["Salón", "Drawing room"], center: [4.5, 3.61], paper: "#f2e8d5",
    colors: ["#604f41", "#887157", "#ab9278", "#625345"], shapes: ["sofa", "side-table"],
    points: [
      { names: ["Sofá", "Sofa"], at: [32, 54], descriptions: ["Sofá principal de la zona de conversación.", "The main sofa in the sitting area."] },
      { names: ["Mesa auxiliar", "Side table"], at: [72, 67], descriptions: ["Mesa baja al lado del sofá.", "A low table beside the sofa."] },
    ],
  },
  Z04: {
    names: ["Comedor", "Dining room"], center: [1.5, 7.5], paper: "#ece0ce",
    colors: ["#665043", "#8d6b52", "#aa8061", "#765139"], shapes: ["table", "cabinet"],
    points: [
      { names: ["Mesa", "Dining table"], at: [40, 61], descriptions: ["Mesa central de madera para el servicio.", "The central wooden dining table."] },
      { names: ["Aparador", "Sideboard"], at: [74, 52], descriptions: ["Aparador auxiliar junto al muro.", "A sideboard against the wall."] },
    ],
  },
  Z05: {
    names: ["Vestíbulo", "Entrance hall"], center: [4.5, 7.5], paper: "#e2e3d5",
    colors: ["#524d43", "#746c58", "#928873", "#63523a"], shapes: ["entry", "coat"],
    points: [
      { names: ["Entrada", "Entrance"], at: [33, 48], descriptions: ["La entrada exterior se sitúa en el borde sur del vestíbulo (I5).", "The exterior entrance is at the south edge of the hall (I5)."] },
      { names: ["Perchero", "Coat stand"], at: [76, 52], descriptions: ["Perchero sencillo junto a la zona de tránsito.", "A simple coat stand beside the walkway."] },
    ],
  },
  Z06: {
    names: ["Cocina", "Kitchen"], center: [7.5, 6.59], paper: "#e7dcc9",
    colors: ["#57564c", "#777667", "#93826c", "#6e6551"], shapes: ["counter", "passage"],
    points: [
      { names: ["Encimera", "Counter"], at: [34, 59], descriptions: ["Superficie de trabajo de la cocina.", "The kitchen work surface."] },
      { names: ["Acceso interior", "Interior doorway"], at: [76, 43], descriptions: ["El acceso conecta con el vestíbulo en el límite H6–H7.", "The doorway connects to the hall at the H6–H7 edge."] },
    ],
  },
};

const cells = Object.fromEntries(footprints.map(([id, row, column, zone]) => [id, { row, column, zone }]));
const exitsByRoom = Object.fromEntries(Object.keys(rooms).map(zone => [zone, []]));
for (const [from, to, kind] of boundaries) {
  if (kind !== "door") continue;
  const first = cells[from].zone;
  const second = cells[to].zone;
  exitsByRoom[first].push({ zone: second, edge: `${from}–${to}` });
  exitsByRoom[second].push({ zone: first, edge: `${from}–${to}` });
}

const params = new URLSearchParams(location.search);
let language = params.get("lang") === "en" ? "en" : "es";
let mode = params.get("view") === "android" || (params.get("view") !== "pc" && innerWidth <= 1000)
  ? "android" : "pc";
let panel = params.get("panel") === "room" || mode === "pc" ? "room" : "plan";
let zone = Object.hasOwn(rooms, params.get("zone")) ? params.get("zone") : "Z01";
let focusRoom = false;
const selectedPoints = {};
const inspections = new Set();
const app = document.querySelector("#mockup");
const t = key => ui[language][key];
const localized = values => values[language === "es" ? 0 : 1];
const roomName = id => localized(rooms[id].names);
const pressed = value => String(Boolean(value));
const selectedPoint = () => selectedPoints[zone] ?? 0;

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
      <nav class="phone-nav" aria-label="${t("title")}">${chooser(panel, "panel", ["plan", "room"])}</nav>
      ${mode === "pc" ? `<div class="current"><p class="muted">${t("current")}</p><strong>${roomName(zone)}</strong></div>` : ""}
    </div>
  </header>`;
}

function edgeMarkup([from, to, kind]) {
  const a = cells[from];
  const b = cells[to];
  const vertical = a.row === b.row;
  const row = vertical ? a.row : Math.max(a.row, b.row);
  const column = vertical ? Math.max(a.column, b.column) : a.column;
  return `<span aria-hidden="true" data-edge="${from}-${to}" class="edge ${kind} ${vertical ? "v" : "h"}"
    style="--row: ${row}; --col: ${column}"></span>`;
}

function plan() {
  const active = id => id === zone ? ' aria-current="location"' : "";
  const mapButtons = Object.entries(rooms).map(([id, room]) =>
    button(`map-${id}`, `room:${id}`, roomName(id),
      ` class="map-room" style="--x: ${room.center[0]}; --y: ${room.center[1]}"${active(id)}`)).join("");
  return `<section class="plan" aria-labelledby="plan-title"${mode === "android" && panel !== "plan" ? " hidden" : ""}>
    <div class="panel-title"><h2 id="plan-title">${t("plan")}</h2><span class="muted">${t("floor")} · N ↑</span></div>
    <figure class="map-shell" aria-label="${t("publicPlan")}">
      <div class="map-coordinates">
        <div class="axis columns" aria-hidden="true">${[..."123456789"].map(i => `<span>${i}</span>`).join("")}</div>
        <div class="axis rows" aria-hidden="true">${[..."ABCDEFGHI"].map(i => `<span>${i}</span>`).join("")}</div>
        <div class="map">
          ${footprints.map(([id, , , room, kind]) => `<span aria-hidden="true" data-cell="${id}" data-zone="${room}"
            class="map-cell ${kind}${room === zone ? " chosen" : ""}" style="--zone: ${rooms[room].paper}"></span>`).join("")}
          ${boundaries.map(edgeMarkup).join("")}${mapButtons}
          <span class="entrance" aria-hidden="true" title="${t("entry")} · I5">↑</span>
        </div>
      </div>
      <figcaption class="key" aria-label="${t("legend")}">
        ━ ${t("wall")} · ╍ ${t("door")} · ▧ ${t("blocked")} · ··· ${t("passage")} · ↑ ${t("entry")} I5
      </figcaption>
    </figure>
    <div class="plan-side">
      <p class="muted">${t("mapHint")}</p>
      <nav class="room-list" aria-label="${t("rooms")}">
        ${Object.keys(rooms).map(id => button(`list-${id}`, `room:${id}`, roomName(id), active(id))).join("")}
      </nav>
    </div>
  </section>`;
}

function roomView() {
  const room = rooms[zone];
  const pointIndex = selectedPoint();
  const choice = room.points[pointIndex];
  const inspected = inspections.has(`${zone}:${pointIndex}`);
  const [scene, wall, floor, wood] = room.colors;
  const [one, two] = room.shapes;
  return `
    <section class="room-card" aria-labelledby="room-title"${mode === "android" && panel !== "room" ? " hidden" : ""}>
      <header class="room-heading">
        <h2 tabindex="-1" id="room-title">${roomName(zone)}</h2>
        <p class="muted">${t("floor")} · ${zone}</p>
      </header>
      <div class="room-body">
        <figure class="scene" style="--scene:${scene}; --wall:${wall}; --floor:${floor}; --wood:${wood}"
          ${room.outdoor ? "data-outdoor" : ""} aria-label="${roomName(zone)} · ${t("sample")}">
          <div class="scene-forms" aria-hidden="true">
            <div class="opening"></div><div class="furniture one ${one}"></div><div class="furniture two ${two}"></div>
          </div>
          ${room.points.map((point, index) => button(`point-${index}`, `point:${index}`, index + 1,
            ` class="point" aria-label="${index + 1} · ${localized(point.names)}"
              aria-pressed="${pressed(index === pointIndex)}" style="--x:${point.at[0]}%; --y:${point.at[1]}%"`)).join("")}
          <figcaption>${t("sample")}</figcaption>
        </figure>
        <div class="inspection paper">
          <h3>${t("details")}</h3>
          <p class="muted">${t("pointHint")}</p>
          <div class="inspection-list">
            ${room.points.map((point, index) => button(`inspection-${index}`, `point:${index}`,
              `<b>${index + 1}</b> ${localized(point.names)}`, ` aria-pressed="${pressed(index === pointIndex)}"`)).join("")}
          </div>
          <div class="detail" aria-live="polite">
            ${inspected ? `<p class="sample-result"><b>${t("inspected")}</b><br>${localized(choice.descriptions)}</p>` : ""}
            ${button("inspect", "inspect", t("inspect") + " · " + localized(choice.names), ' class="primary"')}
          </div>
        </div>
      </div>
      <nav class="exits" aria-label="${t("exits")}">
        <span class="muted">${t("exits")}</span>
        ${exitsByRoom[zone].map(({zone: target, edge}) => button(`exit-${target}`, `room:${target}`,
          `${roomName(target)} <small>↗</small>`, ` aria-label="${roomName(target)} · ${t("door")} ${edge}"`)).join("")}
      </nav>
    </section>`;
}

function render() {
  const key = document.activeElement?.dataset.key;
  const panelScroll = app.querySelector(".inspection")?.scrollTop ?? 0;
  document.documentElement.lang = language;
  app.className = `site ${mode === "android" ? "mobile" : "desktop"}`;
  app.innerHTML = header() + `<div class="layout">${plan()}${roomView()}</div>`;
  app.querySelector(".inspection").scrollTop = panelScroll;
  if (focusRoom) {
    app.querySelector("#room-title")?.focus({ preventScroll: true });
    focusRoom = false;
  } else if (key) {
    app.querySelector(`[data-key="${key}"]`)?.focus({ preventScroll: true });
  }
}

app.addEventListener("click", event => {
  const target = event.target.closest("[data-action]");
  if (!target) return;
  const [action, value] = target.dataset.action.split(":");
  switch (action) {
    case "mode": mode = value; break;
    case "lang": language = value; break;
    case "panel": panel = value; break;
    case "room":
      zone = value;
      panel = "room";
      focusRoom = mode === "android" || target.dataset.key.startsWith("exit-");
      break;
    case "point": selectedPoints[zone] = Number(value); break;
    case "inspect": inspections.add(`${zone}:${selectedPoint()}`); break;
  }
  render();
});

render();
