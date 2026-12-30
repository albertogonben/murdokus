// Geometría pública de mis001_candidate_9x9.json (F3-R03).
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

const words = {
  es: {
    mockup: "Mockup conceptual", title: "Reconstrucción", case: "El último brindis · Finca Valdés",
    pc: "PC", android: "Android horizontal", moments: "Momentos conocidos", completeness: "Fichas obligatorias",
    board: "Hipótesis", people: "Fichas", clues: "Pistas", notes: "Notas", zones: "Zonas", work: "Expediente",
    mandatory: "8 obligatorias", optional: "Víctima opcional", life: "Estado hipotético",
    unknown: "Desconocida", alive: "Viva", dead: "Fallecida", empty: "Por ubicar", place: "Colocar", remove: "Retirar",
    undo: "Deshacer", redo: "Rehacer", row: "Fila", column: "Columna", zoom: "Ampliar", fit: "Vista general",
    wall: "Pared", door: "Puerta", blocked: "Obstáculo", passage: "Solo paso", note: "Nota",
    free: "Ocupable", incomplete: "Tablero incompleto", complete: "Tablero completo",
    blockedError: "Esta casilla no admite fichas.", rowError: "Fila ocupada por otra ficha.",
    columnError: "Columna ocupada por otra ficha.", cellError: "Casilla ocupada por otra ficha.",
    clue1Type: "Evidencia", clue1Source: "Plano público de la finca",
    clue1: "La puerta entre el salón y el despacho está en el límite E6–E7.",
    clue2Type: "Declaración", clue2Source: "Ejemplo de anotación de entrevista",
    clue2: "La persona entrevistada menciona el vestíbulo, sin precisar el momento.",
    pin: "Marcar", unpin: "Marcada", annotation: "Anotación del jugador",
    draftNote: "Revisar el paso hacia el vestíbulo.", notePlaceholder: "Escribe una nota de este momento.",
    saveNote: "Guardar nota", discard: "Marcar descarte", undiscard: "Quitar descarte",
    selected: "Casilla", back: "Volver al tablero", remembered: "Notas de este momento",
  },
  en: {
    mockup: "Concept mockup", title: "Reconstruction", case: "The Last Toast · Finca Valdés",
    pc: "PC", android: "Android landscape", moments: "Known moments", completeness: "Required pieces",
    board: "Hypothesis", people: "Pieces", clues: "Clues", notes: "Notes", zones: "Zones", work: "Case file",
    mandatory: "8 required", optional: "Optional victim", life: "Hypothetical status",
    unknown: "Unknown", alive: "Alive", dead: "Dead", empty: "Unplaced", place: "Place", remove: "Remove",
    undo: "Undo", redo: "Redo", row: "Row", column: "Column", zoom: "Enlarge", fit: "Overview",
    wall: "Wall", door: "Door", blocked: "Obstacle", passage: "Passage only", note: "Note",
    free: "Occupiable", incomplete: "Incomplete board", complete: "Board complete",
    blockedError: "This cell cannot hold a piece.", rowError: "Another piece occupies this row.",
    columnError: "Another piece occupies this column.", cellError: "Another piece occupies this cell.",
    clue1Type: "Evidence", clue1Source: "Public estate plan",
    clue1: "The door between the drawing room and the study is on the E6–E7 edge.",
    clue2Type: "Statement", clue2Source: "Sample interview note",
    clue2: "The interviewee mentions the entrance hall without specifying the time.",
    pin: "Mark", unpin: "Marked", annotation: "Player annotation",
    draftNote: "Review the passage to the entrance hall.", notePlaceholder: "Write a note for this moment.",
    saveNote: "Save note", discard: "Mark as ruled out", undiscard: "Clear mark",
    selected: "Cell", back: "Back to board", remembered: "Notes for this moment",
  },
};

const zoneInfo = {
  Z08: ["JAR", "GDN", "Jardín", "Garden", "#e0e1ce", "A2"],
  Z07: ["TER", "TER", "Terraza", "Terrace", "#e9e1d0", "A5"],
  Z02: ["DES", "STD", "Despacho", "Study", "#eee1ce", "A8"],
  Z01: ["BIB", "LIB", "Biblioteca", "Library", "#eadbc6", "D1"],
  Z03: ["SAL", "DRW", "Salón", "Drawing room", "#f2e8d5", "D5"],
  Z04: ["COM", "DIN", "Comedor", "Dining room", "#ece0ce", "G2"],
  Z05: ["VES", "HAL", "Vestíbulo", "Entrance hall", "#e2e3d5", "G5"],
  Z06: ["COC", "KIT", "Cocina", "Kitchen", "#e7dcc9", "G8"],
};
const people = {
  1: "Adrián", 2: "Beatriz", 3: "Gabriel", 4: "Marina",
  5: "Teresa", 6: "Hugo", 7: "Isabel", 8: "Nicolás", V: "Alejandro",
};
const cells = Object.fromEntries(footprints.map(([id, row, column, zone, kind]) => [
  id, { row, column, zone, kind },
]));
const momentLabels = ["19:10", "19:25", "19:40"];
const params = new URLSearchParams(location.search);
let language = params.get("lang") === "en" ? "en" : "es";
let mode = params.get("view") === "android" || (params.get("view") !== "pc" && innerWidth <= 1000)
  ? "android" : "pc";
let moment = 1;
let selected = "G3";
let piece = "7";
let panel = "clues";
let phonePanel = "people";
let zoom = false;
let message = "";
let focusedCell = false;
const pinned = new Set();
const emptyDraft = () => ({ placements: {}, life: "unknown", notes: {}, discards: [] });
const example = emptyDraft();
example.placements = { 1: "A1", 2: "B4", 3: "C8", 4: "D2", 5: "E6", 6: "F7", V: "I9" };
example.notes.G3 = { example: true };
const histories = [[emptyDraft()], [example], [emptyDraft()]];
const cursors = [0, 0, 0];
const app = document.querySelector("#mockup");

const t = key => words[language][key];
const draft = () => histories[moment][cursors[moment]];
const zoneName = zone => zoneInfo[zone][language === "es" ? 2 : 3];
const zoneCode = zone => zoneInfo[zone][language === "es" ? 0 : 1];
const noteText = note => note?.example ? t("draftNote") : note ?? "";
const occupant = id => Object.keys(people).find(key => draft().placements[key] === id);
const pressed = value => String(Boolean(value));
const disabled = value => value ? " disabled" : "";
const escapeText = text => String(text).replace(/[&<>"']/g, char => ({
  "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;",
})[char]);

function button(key, action, label, options = "") {
  return `<button type="button" data-key="${key}" data-action="${action}"${options}>${label}</button>`;
}

function token(id) {
  return `<span aria-hidden="true" class="token${id === "V" ? " victim" : ""}">${id}</span>`;
}

function chooser(value, action, entries) {
  return entries.map(key => button(`${action}-${key}`, `${action}:${key}`, t(key),
    ` aria-pressed="${pressed(key === value)}"`)).join("");
}

function header() {
  const count = Object.keys(draft().placements).filter(key => key !== "V").length;
  return `
    <header>
      <div class="preview">
        <div><span class="brand">Murdokus</span><span class="preview-label">${t("mockup")}</span></div>
        <div class="choices">
          ${chooser(mode, "mode", ["pc", "android"])}
          ${["es", "en"].map(lang => button(`lang-${lang}`, `lang:${lang}`, lang.toUpperCase(),
            ` aria-pressed="${pressed(language === lang)}"`)).join("")}
        </div>
      </div>
      <div class="masthead">
        <div><h1>${t("title")}</h1><p class="case-name">${t("case")}</p></div>
        <div class="completion" aria-live="polite">
          <strong class="tabular">${count} / 8</strong> <span class="meta muted">${t("completeness")}</span>
          <p class="meta">${t(count === 8 ? "complete" : "incomplete")}</p>
        </div>
      </div>
      <nav class="timeline" aria-label="${t("moments")}">
        <span class="muted meta">${t("moments")}</span>
        ${momentLabels.map((label, index) => button(`moment-${index}`, `moment:${index}`, label,
          ` class="tabular" aria-pressed="${pressed(moment === index)}"`)).join("")}
      </nav>
    </header>`;
}

function roster() {
  const state = draft();
  const person = (id, name) => button(`piece-${id}`, `piece:${id}`, `${token(id)}
    <span><strong>${name}</strong><small>${id === "V"
      ? [t("optional"), state.placements[id]].filter(Boolean).join(" · ")
      : state.placements[id] ?? t("empty")}</small></span>`,
    ` class="person${id === "V" ? " person-victim" : ""}" aria-pressed="${pressed(id === piece)}"
       aria-label="${name}${id === "V" ? " · " + t("optional") : ""} · ${state.placements[id] ?? t("empty")}"`);
  const options = (values, chosen) => values.map(value => `<option${value === chosen ? " selected" : ""}>${value}</option>`).join("");
  return `
    <section class="roster" aria-label="${t("people")}">
      <div class="panel-heading"><h2>${t("people")}</h2><span class="meta muted">${t("mandatory")}</span></div>
      <div class="roster-list">
        ${Object.entries(people).filter(([id]) => id !== "V").map(([id, name]) => person(id, name)).join("")}
      </div>
      <div class="victim-group">
        ${person("V", people.V)}
        <label class="life-label meta"><span>${t("life")}</span>
          <select data-key="life" data-select="life">
            ${["unknown", "alive", "dead"].map(key => `<option value="${key}"${state.life === key ? " selected" : ""}>${t(key)}</option>`).join("")}
          </select>
        </label>
      </div>
      <div class="coordinate-controls">
        <select data-key="row" data-select="row" aria-label="${t("row")}">${options([..."ABCDEFGHI"], selected[0])}</select>
        <select data-key="column" data-select="column" aria-label="${t("column")}">${options([..."123456789"], selected[1])}</select>
      </div>
      <div class="edit-actions">
        ${button("place", "place", t("place"), ' class="primary"')}
        ${button("remove", "remove", t("remove"), disabled(!occupant(selected)))}
        ${button("undo", "undo", t("undo"), disabled(cursors[moment] === 0))}
        ${button("redo", "redo", t("redo"), disabled(cursors[moment] + 1 >= histories[moment].length))}
      </div>
      <p class="alert" role="status"${message ? "" : " hidden"}>${message ? "△ " + t(message) : ""}</p>
    </section>`;
}

function cellMarkup([id, , , zone, kind]) {
  const state = draft();
  const onCell = occupant(id);
  const hasNote = Boolean(state.notes[id]);
  const labels = [id, zoneName(zone), t(kind)];
  if (onCell) labels.push(people[onCell]);
  if (hasNote) labels.push(t("note"));
  const chosen = id === selected;
  const discard = state.discards.includes(id);
  if (discard) labels.push(t("undiscard"));
  const label = onCell ? token(onCell) : (zoneInfo[zone][5] === id ? `<small>${zoneCode(zone)}</small>` : "");
  return `<button type="button" class="cell ${kind}${discard ? " discard" : ""}" data-key="cell-${id}"
      data-action="cell:${id}" data-cell="${id}" tabindex="${chosen ? 0 : -1}" aria-pressed="${pressed(chosen)}"
      aria-label="${labels.join(" · ")}" style="--zone: ${zoneInfo[zone][4]}">
      ${label}${hasNote ? '<span aria-hidden="true" class="note-mark">N</span>' : ""}
    </button>`;
}

function edgeMarkup([from, to, kind]) {
  const a = cells[from];
  const b = cells[to];
  const vertical = a.row === b.row;
  const row = vertical ? a.row : Math.max(a.row, b.row);
  const column = vertical ? Math.max(a.column, b.column) : a.column;
  return `<span aria-hidden="true" data-edge="${from}-${to}" class="edge ${kind} ${vertical ? "vertical" : "horizontal"}"
    style="--row: ${row}; --col: ${column}"></span>`;
}

function zones() {
  return `<ul class="zone-list" aria-label="${t("zones")}">${Object.keys(zoneInfo).map(zone =>
    `<li><b>${zoneCode(zone)}</b> ${zoneName(zone)}</li>`).join("")}</ul>`;
}

function board() {
  return `
    <section class="board-column${zoom ? " zoom" : ""}" aria-labelledby="board-title">
      <div class="board-heading">
        <h2 id="board-title"><span aria-hidden="true">◇</span> ${t("board")} · <span class="tabular">${momentLabels[moment]}</span></h2>
        ${button("zoom", "zoom", t(zoom ? "fit" : "zoom"), ` aria-pressed="${pressed(zoom)}"`)}
      </div>
      <div class="board-wrap">
        <div class="board">
          <div class="column-labels" aria-hidden="true">${[..."123456789"].map(i => `<span>${i}</span>`).join("")}</div>
          <div class="row-labels" aria-hidden="true">${[..."ABCDEFGHI"].map(i => `<span>${i}</span>`).join("")}</div>
          <div class="grid paper" role="group" aria-labelledby="board-title">
            ${footprints.map(cellMarkup).join("")}${boundaries.map(edgeMarkup).join("")}
          </div>
        </div>
      </div>
      <div class="board-footer">
        <b>${selected} · ${zoneName(cells[selected].zone)}</b>
        <span>━ ${t("wall")} · ╍ ${t("door")} · ▧ ${t("blocked")} · ··· ${t("passage")} · N ${t("note")}</span>
      </div>
      ${mode === "pc" ? zones() : ""}
    </section>`;
}

function clues() {
  return [1, 2].map(index => `
    <article class="evidence">
      <div class="flags">
        <span class="tag${index === 2 ? " statement" : ""}">${t(`clue${index}Type`)}</span>
        ${button(`pin-${index}`, `pin:${index}`, t(pinned.has(index) ? "unpin" : "pin"),
          ` class="pin" aria-pressed="${pressed(pinned.has(index))}" aria-label="${t(pinned.has(index) ? "unpin" : "pin")} · ${t(`clue${index}Type`)}"`)}
      </div>
      <p>${t(`clue${index}`)}</p>
      <p class="muted meta">${t(`clue${index}Source`)}</p>
    </article>`).join("") +
    `<div class="summary"><strong class="meta">◇ ${t("annotation")} · ${selected}</strong>
      <p>${escapeText(noteText(draft().notes[selected]) || t("notePlaceholder"))}</p></div>`;
}

function notes() {
  const present = draft().discards.includes(selected);
  return `<div class="note-form">
    <label for="note-text">${t("annotation")} · ${selected}</label>
    <textarea id="note-text" data-key="note-text" placeholder="${t("notePlaceholder")}">${escapeText(noteText(draft().notes[selected]))}</textarea>
    ${button("save-note", "save-note", t("saveNote"))}
    ${button("discard", "discard", t(present ? "undiscard" : "discard"), ` aria-pressed="${pressed(present)}"`)}
  </div>`;
}

function inspector() {
  const mobile = mode === "android";
  const current = mobile ? phonePanel : panel;
  const body = { people: roster, clues, notes, zones }[current];
  return `<section class="inspector${current === "people" ? "" : " paper"}" aria-label="${t("work")}">
    <div class="inspector-header"><h2>${t("work")}</h2><span class="meta muted">${selected}</span></div>
    <nav class="tabbar" aria-label="${t("work")}">
      ${chooser(current, "panel", mobile ? ["people", "clues", "notes", "zones"] : ["clues", "notes"])}
    </nav>
    <div class="inspector-content">${body()}</div>
  </section>`;
}

function render() {
  document.documentElement.lang = language;
  const key = document.activeElement?.dataset.key;
  const previous = app.querySelector(".board-wrap");
  const scroll = [previous?.scrollLeft ?? 0, previous?.scrollTop ?? 0];
  const inspectorTop = app.querySelector(".inspector-content")?.scrollTop ?? 0;
  app.className = `mockup ${mode === "android" ? "mobile" : "desktop"}`;
  app.innerHTML = header() + `<div class="layout">${mode === "pc" ? roster() : ""}${board()}${inspector()}</div>`;
  const current = app.querySelector(".board-wrap");
  current.scrollTo(...scroll);
  app.querySelector(".inspector-content").scrollTop = inspectorTop;
  if (focusedCell) {
    app.querySelector(`[data-cell="${selected}"]`)?.focus();
    focusedCell = false;
  } else if (key) {
    app.querySelector(`[data-key="${key}"]`)?.focus({ preventScroll: true });
  }
}

function edit(change) {
  const next = structuredClone(draft());
  change(next);
  histories[moment].splice(++cursors[moment], Infinity, next);
}

function place() {
  const target = cells[selected];
  if (target.kind !== "free") {
    message = "blockedError";
    return;
  }
  const taken = Object.entries(draft().placements).filter(([id]) => id !== piece).map(([, id]) => id);
  if (taken.includes(selected)) message = "cellError";
  else if (taken.some(id => cells[id].row === target.row)) message = "rowError";
  else if (taken.some(id => cells[id].column === target.column)) message = "columnError";
  else if (draft().placements[piece] !== selected) edit(next => { next.placements[piece] = selected; });
}

app.addEventListener("click", event => {
  const control = event.target.closest("[data-action]");
  if (!control) return;
  const [action, value] = control.dataset.action.split(":");
  message = "";
  switch (action) {
    case "mode": mode = value; zoom = false; break;
    case "lang": language = value; break;
    case "moment": moment = Number(value); break;
    case "cell": selected = value; focusedCell = true; break;
    case "piece": piece = value; break;
    case "panel":
      if (mode === "android") phonePanel = value;
      else panel = value;
      break;
    case "zoom": zoom = !zoom; break;
    case "place": place(); break;
    case "remove": {
      const current = occupant(selected);
      if (current) edit(next => { delete next.placements[current]; });
      break;
    }
    case "undo": cursors[moment] -= 1; break;
    case "redo": cursors[moment] += 1; break;
    case "pin": {
      const index = Number(value);
      if (pinned.has(index)) pinned.delete(index);
      else pinned.add(index);
      break;
    }
    case "save-note": {
      const nextNote = app.querySelector("#note-text").value.trim();
      edit(next => {
        if (nextNote) next.notes[selected] = nextNote;
        else delete next.notes[selected];
      });
      break;
    }
    case "discard":
      edit(next => {
        if (next.discards.includes(selected)) next.discards = next.discards.filter(id => id !== selected);
        else next.discards.push(selected);
      });
      break;
  }
  render();
});

app.addEventListener("change", event => {
  const control = event.target;
  message = "";
  switch (control.dataset.select) {
    case "row": selected = control.value + selected[1]; break;
    case "column": selected = selected[0] + control.value; break;
    case "life": edit(next => { next.life = control.value; }); break;
    default: return;
  }
  render();
  if (zoom) {
    const tile = app.querySelector(`[data-cell="${selected}"]`);
    const viewport = app.querySelector(".board-wrap");
    viewport.scrollTo(Math.max(0, tile.offsetLeft - tile.clientWidth), Math.max(0, tile.offsetTop - tile.clientHeight));
  }
});

app.addEventListener("keydown", event => {
  const from = event.target.dataset.cell;
  const steps = { ArrowLeft: [0, -1], ArrowRight: [0, 1], ArrowUp: [-1, 0], ArrowDown: [1, 0] };
  if (!from || !steps[event.key]) return;
  event.preventDefault();
  const [x, y] = steps[event.key];
  const { row, column } = cells[from];
  const next = footprints.find(([, r, c]) => r === row + x && c === column + y);
  if (next) {
    selected = next[0];
    focusedCell = true;
    message = "";
    render();
  }
});

render();
