const params = new URLSearchParams(location.search);
const cases = {
  toast: {
    name: ["El último brindis", "The Last Toast"], site: ["Finca Valdés", "Valdés Estate"],
    intro: ["Una reunión privada termina con una llamada al despacho. La familia solicita una investigación en la finca.",
      "A private gathering ends with a call to the office. The family asks for an investigation at the estate."],
  },
  station: {
    name: ["La carta de la estación", "The Station Letter"], site: ["Estación del Norte", "North Station"],
    intro: ["La dirección de la estación solicita revisar lo ocurrido durante el último turno. El vestíbulo sigue abierto.",
      "Station management requests a review of the last shift. The main hall remains open."],
  },
  viewpoint: {
    name: ["Niebla en el mirador", "Fog at the Lookout"], site: ["Mirador de las Jaras", "Jaras Lookout"],
    intro: ["La encargada del mirador ha pedido una visita. El personal puede recibirte en la entrada.",
      "The lookout manager has requested a visit. Staff can meet you at the entrance."],
  },
  envelope: {
    name: ["El sobre del invernadero", "The Greenhouse Envelope"], site: ["Casa del Invernadero", "Greenhouse House"],
    intro: ["El despacho recibe un aviso desde una residencia con invernadero. El personal aguarda en la entrada.",
      "The office receives a call from a residence with a greenhouse. Staff are waiting at the entrance."],
  },
};

const offers = ["toast", "station", "viewpoint"];
const results = [
  { id: "h3", caseId: "envelope", repeat: true, outcome: "partial", score: 82, reputation: 1, seed: "A019", difficulty: "standard", saved: "2026-12-30T12:15:00" },
  { id: "h2", caseId: "envelope", repeat: false, outcome: "partial", score: 74, reputation: 2, seed: "A019", difficulty: "standard", saved: "2026-12-28T15:40:00" },
  { id: "h1", caseId: "station", repeat: false, outcome: "unresolved", score: 58, reputation: 0, seed: "B027", difficulty: "guided", saved: "2026-12-26T17:15:00" },
];

const state = {
  lang: params.get("lang") === "en" ? "en" : "es",
  device: params.get("device") === "android" ? "android" : "pc",
  view: "home",
  panel: "list",
  selectedCase: "toast",
  selectedResult: "h2",
  historyFilter: "all",
  largeText: false,
  nextFailure: false,
  slots: [
    { id: 1, caseId: "toast", saved: "2026-12-30T16:20:00", saveKind: "auto", repeat: false, difficulty: "standard" },
    { id: 2, caseId: "station", saved: "2026-12-29T19:05:00", saveKind: "manual", repeat: false, difficulty: "guided" },
  ],
  active: null,
  attempt: null,
  timer: null,
};

const root = document.querySelector("#mockup");
const l = (es, en) => state.lang === "en" ? en : es;
const title = id => l(...cases[id].name);
const site = id => l(...cases[id].site);
const date = value => new Intl.DateTimeFormat(state.lang === "en" ? "en-GB" : "es-ES",
  { dateStyle: "medium", timeStyle: "short" }).format(new Date(value));

function navItems() {
  return [
    ["home", l("Despacho", "Office")],
    ["cases", l("Encargos", "Assignments")],
    ["saves", l("Partidas", "Saved games")],
    ["history", l("Historial", "History")],
    ["stats", l("Estadísticas", "Statistics")],
    ["settings", l("Ajustes", "Settings")],
  ];
}

function stats() {
  const firsts = results.filter(entry => !entry.repeat);
  return {
    firsts: firsts.length,
    resolved: firsts.filter(entry => entry.outcome === "partial" || entry.outcome === "complete").length,
    average: Math.round(firsts.reduce((sum, entry) => sum + entry.score, 0) / firsts.length),
    repeated: results.length - firsts.length,
  };
}

function latest() {
  return state.slots.reduce((current, slot) => Date.parse(slot.saved) >= Date.parse(current.saved) ? slot : current);
}

function saveLabel(kind) {
  return kind === "auto" ? l("Guardado automático", "Autosave") : l("Guardado manual", "Manual save");
}

function outcome(entry) {
  return entry.outcome === "partial" ? l("Resolución parcial", "Partial resolution") : l("Sin resolver", "Unresolved");
}

function reputation() {
  return l("En ascenso", "Rising");
}

function heading() {
  return navItems().find(([id]) => id === state.view)?.[1] ||
    (state.view === "active" ? l("Partida en curso", "Investigation in progress") : l("Abrir encargo", "Open assignment"));
}

function shell(content) {
  const inProgress = ["launch", "generation", "error", "intro"].includes(state.view);
  return `<div class="frame ${state.largeText ? "text-setting" : ""}" data-device="${state.device}">
    <header class="mast">
      <div><p class="section-label">Murdokus</p><h1 tabindex="-1">${heading()}</h1></div>
      <div class="modes" role="group" aria-label="${l("Formato e idioma", "Layout and language")}">
        <button data-device-button="pc" aria-pressed="${state.device === "pc"}">PC</button>
        <button data-device-button="android" aria-pressed="${state.device === "android"}">${l("Android horizontal", "Android landscape")}</button>
        <button data-action="language" aria-label="${l("Cambiar a inglés", "Switch to Spanish")}">${l("EN", "ES")}</button>
      </div>
    </header>
    <nav class="nav" aria-label="${l("Navegación del despacho", "Office navigation")}">
      ${navItems().map(([id, label]) => `<button data-nav="${id}" aria-pressed="${state.view === id || (id === "cases" && inProgress)}">${label}</button>`).join("")}
    </nav>
    <div class="work">${content}</div>
  </div>`;
}

function home() {
  const slot = latest();
  const overview = stats();
  return `<div class="dashboard">
    <section class="desk">
      <div class="desk-copy">
        <p class="status-line"><span class="tag">${l("En investigación", "Under investigation")}</span>${site(slot.caseId)}</p>
        <h2 tabindex="-1">${title(slot.caseId)}</h2>
        <p>${saveLabel(slot.saveKind)} · ${date(slot.saved)}</p>
        <div class="actions">
          <button class="primary" data-resume="${slot.id}">${l("Continuar partida", "Continue investigation")}</button>
          <button data-nav="saves">${l("Ver partidas", "View saved games")}</button>
        </div>
      </div>
    </section>
    <aside class="panel">
      <h2 class="subhead">${l("Perfil de carrera", "Career profile")}</h2>
      <dl>
        <div class="section-row"><dt>${l("Reputación", "Reputation")}</dt><dd class="profile-term">${reputation()}</dd></div>
        <div class="section-row"><dt>${l("Casos nuevos cerrados", "First-time cases closed")}</dt><dd data-stat="firsts">${overview.firsts}</dd></div>
        <div class="section-row"><dt>${l("Puntuación media · casos nuevos", "Average score · first-time cases")}</dt><dd data-stat="average">${overview.average} / 100</dd></div>
      </dl>
      <button data-nav="stats">${l("Ver estadísticas", "View statistics")}</button>
    </aside>
    <section class="panel start-list">
      <h2>${l("Encargos", "Assignments")}</h2>
      <div class="items">${offers.map(id => caseButton(id, false)).join("")}</div>
    </section>
  </div>`;
}

function caseButton(id, inList) {
  const info = id === "viewpoint" ? l("Disponible más adelante", "Available later") : site(id);
  return `<button class="item" data-case="${id}" ${inList ? `aria-current="${state.selectedCase === id}"` : ""}>
    <span><strong>${title(id)}</strong><span class="meta">${info}</span></span><span aria-hidden="true">›</span></button>`;
}

function catalog() {
  const id = state.selectedCase;
  const locked = id === "viewpoint";
  return `<div class="catalog" data-panel="${state.panel}">
    <section class="panel collection">
      <h2 tabindex="-1">${l("Selección de encargos", "Choose an assignment")}</h2>
      <div class="list">${offers.map(item => caseButton(item, true)).join("")}</div>
    </section>
    <section class="paper detail">
      <button class="back-list" data-action="list">‹ ${l("Volver a encargos", "Back to assignments")}</button>
      <h2 class="details-title" tabindex="-1">${title(id)}</h2>
      <p class="detail-text">${l(...cases[id].intro)}</p>
      ${locked ? `<p class="notice">${l("Disponible más adelante, con mayor reputación.", "Available later, with higher reputation.")}</p>`
        : `<div class="actions"><button class="primary" data-action="choose">${l("Elegir encargo", "Choose assignment")}</button></div>`}
    </section>
  </div>`;
}

function saves() {
  return `<section class="paper single">
    <h2 tabindex="-1">${l("Partidas guardadas", "Saved games")}</h2>
    <div class="list">${[...state.slots].sort((a, b) => Date.parse(b.saved) - Date.parse(a.saved) || b.id - a.id).map(slot =>
      `<div class="section-row" data-slot="${slot.id}">
        <div><h3>${title(slot.caseId)}</h3><span class="row-meta dim">${l("Partida", "Save")} ${slot.id} ·
          ${slot.repeat ? l("Repetición", "Replay") : l("En investigación", "Under investigation")} · ${saveLabel(slot.saveKind)} · ${date(slot.saved)}</span></div>
        <button data-resume="${slot.id}" aria-label="${l("Continuar partida", "Continue save")} ${slot.id}">${l("Continuar", "Continue")}</button>
      </div>`).join("")}</div>
  </section>`;
}

function resultButton(entry) {
  const type = entry.repeat ? l("Repetición", "Replay") : l("Caso nuevo", "First-time case");
  return `<button class="item" data-result="${entry.id}" aria-current="${state.selectedResult === entry.id}">
    <span><strong>${title(entry.caseId)}</strong><span class="meta">${type} · ${outcome(entry)}</span></span>
    <span class="score">${entry.score}<span class="meta">/ 100</span></span>
  </button>`;
}

function history() {
  const entries = results.filter(entry => state.historyFilter === "all" || entry.repeat === (state.historyFilter === "repeat"));
  const entry = entries.find(item => item.id === state.selectedResult) || entries[0];
  const tabs = [["all", l("Todos", "All")], ["new", l("Casos nuevos", "First-time cases")], ["repeat", l("Repeticiones", "Replays")]];
  return `<div class="history" data-panel="${state.panel}">
    <section class="panel collection">
      <h2 tabindex="-1">${l("Casos cerrados", "Closed cases")}</h2>
      <div class="filters" role="group" aria-label="${l("Tipo de partida", "Playthrough type")}">
        ${tabs.map(([id, label]) => `<button data-filter="${id}" aria-pressed="${state.historyFilter === id}">${label}</button>`).join("")}
      </div>
      <div class="list">${entries.map(resultButton).join("")}</div>
    </section>
    <section class="paper detail">
      <button class="back-list" data-action="list">‹ ${l("Volver al historial", "Back to history")}</button>
      <h2 tabindex="-1">${title(entry.caseId)}</h2>
      <p>${outcome(entry)} · ${date(entry.saved)}</p>
      <dl>
        <div class="section-row"><dt>${l("Puntuación", "Score")}</dt><dd>${entry.score} / 100</dd></div>
        <div class="section-row"><dt>${l("Reputación registrada", "Recorded reputation")} </dt><dd>+${entry.reputation}</dd></div>
        <div class="section-row"><dt>${l("Semilla de muestra", "Sample seed")}</dt><dd><code>${entry.seed}</code></dd></div>
      </dl>
      <div class="actions">
        <button class="primary" data-replay="${entry.id}">${l("Repetir esta semilla", "Replay this seed")}</button>
        ${entry.id === "h2" ? `<a class="button" href="../F3-V08/mockup.html?device=${state.device}&amp;lang=${state.lang}" target="_blank" rel="noopener">${l("Ver ejemplo de veredicto ↗", "View sample verdict ↗")}</a>` : ""}
      </div>
    </section>
  </div>`;
}

function statistics() {
  const overview = stats();
  return `<section class="paper">
    <h2 tabindex="-1">${l("Resumen de carrera", "Career summary")}</h2>
    <p>${l("La resolución y la puntuación media se muestran para casos nuevos. Las repeticiones tienen su propio recuento.",
      "Resolution count and average score cover first-time cases. Replays have their own count.")}</p>
    <div class="stats-grid">
      <section class="panel"><h3>${l("Casos nuevos resueltos", "First-time cases resolved")}</h3>
        <data data-stat="resolved" value="${overview.resolved}">${overview.resolved} / ${overview.firsts}</data></section>
      <section class="panel"><h3>${l("Puntuación media", "Average score")}</h3>
        <data data-stat="average" value="${overview.average}">${overview.average} / 100</data></section>
      <section class="panel"><h3>${l("Repeticiones cerradas", "Completed replays")}</h3>
        <data data-stat="repeated" value="${overview.repeated}">${overview.repeated}</data></section>
    </div>
    <p class="notice">${l("Reputación", "Reputation")} · <strong>${reputation()}</strong></p>
  </section>`;
}

function settings() {
  return `<section class="paper single settings-list">
    <h2 tabindex="-1">${l("Preferencias", "Preferences")}</h2>
    <div class="list">
      <div class="section-row"><label>${l("Idioma", "Language")} <select id="locale">
        <option value="es" ${state.lang === "es" ? "selected" : ""}>Español</option>
        <option value="en" ${state.lang === "en" ? "selected" : ""}>English</option>
      </select></label></div>
      <div class="section-row"><label><input id="large-text" type="checkbox" ${state.largeText ? "checked" : ""}>
        ${l("Texto ampliado", "Larger text")}</label></div>
      <div class="section-row"><label><input id="mock-failure" type="checkbox" ${state.nextFailure ? "checked" : ""}>
        ${l("Simular un fallo al abrir el próximo encargo", "Simulate a failure when opening the next assignment")}</label></div>
    </div>
  </section>`;
}

function launch() {
  const attempt = state.attempt;
  const difficulties = [["guided", l("Guiada", "Guided")], ["standard", l("Estándar", "Standard")],
    ["demanding", l("Exigente", "Challenging")]];
  return `<section class="paper single">
    <h2 tabindex="-1">${title(attempt.caseId)}</h2>
    <p>${l(...cases[attempt.caseId].intro)}</p>
    ${attempt.seed ? `<p class="notice">${l("Repetición · Semilla", "Replay · Seed")} <code>${attempt.seed}</code></p>` : ""}
    <label class="field">${l("Dificultad de muestra", "Sample difficulty")}
      <select id="difficulty" ${attempt.seed ? "disabled" : ""}>${difficulties.map(([id, label]) =>
        `<option value="${id}" ${attempt.difficulty === id ? "selected" : ""}>${label}</option>`).join("")}</select></label>
    <div class="actions"><button data-action="back-attempt">‹ ${l("Volver", "Back")}</button>
      <button class="primary" data-action="start">${l("Abrir nueva partida", "Open new investigation")}</button></div>
  </section>`;
}

function generation() {
  return `<section class="paper single generation">
    <h2 tabindex="-1">${l("Preparando el expediente", "Preparing the case file")}</h2>
    <p role="status">${l("Preparando y validando el encargo de muestra.", "Preparing and validating the sample assignment.")}</p>
    <progress aria-label="${l("Preparación en curso", "Preparation in progress")}"></progress>
    <div class="actions"><button data-action="cancel-generation">${l("Cancelar", "Cancel")}</button></div>
  </section>`;
}

function failure() {
  return `<section class="paper single">
    <h2 tabindex="-1">${l("No se pudo abrir el encargo", "Could not open the assignment")}</h2>
    <p class="notice warning" role="alert">${l("Puedes reintentar o volver a la selección. Las partidas guardadas siguen disponibles.",
      "Retry or return to selection. Saved investigations remain available.")}</p>
    <div class="actions"><button data-action="back-attempt">‹ ${l("Volver", "Back")}</button>
      <button class="primary" data-action="start">${l("Reintentar", "Retry")}</button></div>
  </section>`;
}

function introduction(reread = false) {
  const slot = state.active;
  return `<section class="paper single">
    <h2 tabindex="-1">${title(slot.caseId)}</h2>
    <p>${l(...cases[slot.caseId].intro)}</p>
    <p class="notice">${saveLabel(slot.saveKind)} · ${date(slot.saved)}</p>
    <div class="actions"><button data-action="guide">${l("Ver orientación", "Read guidance")}</button>
      <button class="primary" data-action="enter">${reread ? l("Volver a la partida", "Back to investigation")
        : l("Entrar en la partida", "Enter investigation")}</button></div>
  </section>`;
}

function guidance() {
  return `<section class="paper single">
    <h2 tabindex="-1">${l("Primeros pasos", "First steps")}</h2>
    <p>${l("Puedes comenzar por el plano, consultar el expediente y guardar cuando necesites volver al despacho.",
      "Start with the plan, consult the case file, or save when you need to return to the office.")}</p>
    <div class="actions">
      <button data-action="close-guide">‹ ${l("Volver a la introducción", "Back to introduction")}</button>
      <button class="primary" data-action="enter">${l("Entrar en la partida", "Enter investigation")}</button>
    </div>
  </section>`;
}

function active() {
  const slot = state.active;
  const n = slot.caseId === "toast";
  return `<section class="paper single">
    <h2 tabindex="-1">${title(slot.caseId)}</h2>
    <p>${l("Partida", "Save")} ${slot.id} · ${slot.repeat ? l("Repetición", "Replay") : l("En investigación", "Under investigation")}</p>
    <p class="notice" role="status">${saveLabel(slot.saveKind)} · ${date(slot.saved)}</p>
    <div class="actions">
      ${n ? `<a class="button" href="../F3-V06/mockup.html?device=${state.device}&amp;lang=${state.lang}" target="_blank" rel="noopener">${l("Ver ejemplo de expediente ↗", "View sample case file ↗")}</a>` : ""}
      <button data-action="reread">${l("Releer introducción", "Reread introduction")}</button>
      <button data-action="save" class="primary">${l("Guardar partida", "Save investigation")}</button>
      <button data-nav="home">${l("Volver al despacho", "Return to office")}</button>
    </div>
  </section>`;
}

function openAttempt(caseId, from, replay) {
  state.attempt = { caseId, from, seed: replay?.seed, difficulty: replay?.difficulty || "standard" };
  state.view = "launch";
}

function start() {
  const attempt = state.attempt;
  const fail = state.nextFailure;
  state.nextFailure = false;
  state.view = "generation";
  state.timer = setTimeout(() => {
    state.timer = null;
    if (fail) state.view = "error";
    else {
      state.active = {
        id: state.slots.length + 1, caseId: attempt.caseId, saved: new Date().toISOString(),
        saveKind: "auto", repeat: Boolean(attempt.seed), seed: attempt.seed, difficulty: attempt.difficulty,
      };
      state.slots.push(state.active);
      state.view = "intro";
    }
    render("h2");
  }, 450);
}

function render(focus) {
  document.documentElement.lang = state.lang;
  document.title = `${heading()} · Murdokus`;
  const views = { home, cases: catalog, saves, history, stats: statistics, settings, launch, generation, error: failure,
    intro: introduction, reread: () => introduction(true), guide: guidance, active };
  root.innerHTML = shell(views[state.view]());
  if (focus) root.querySelector(focus)?.focus();
}

root.addEventListener("change", event => {
  const { id, checked, value } = event.target;
  if (id === "locale") state.lang = value;
  else if (id === "large-text") state.largeText = checked;
  else if (id === "mock-failure") state.nextFailure = checked;
  else if (id === "difficulty") { state.attempt.difficulty = value; return; }
  else return;
  render(`#${id}`);
});

root.addEventListener("click", event => {
  const button = event.target.closest("button");
  if (!button) return;
  const { action, nav, resume, deviceButton, result, replay, filter, case: caseId } = button.dataset;
  let focus = "h2";
  if (nav) {
    clearTimeout(state.timer);
    state.timer = null;
    state.view = nav;
    state.panel = "list";
    focus = `.nav [data-nav="${nav}"]`;
  } else if (resume) {
    state.active = state.slots.find(slot => slot.id === Number(resume));
    state.view = "active";
  } else if (caseId) {
    state.selectedCase = caseId;
    state.view = "cases";
    state.panel = "detail";
    focus = ".detail h2";
  } else if (result) {
    state.selectedResult = result;
    state.panel = "detail";
    focus = ".detail h2";
  } else if (filter) {
    state.historyFilter = filter;
    const entries = results.filter(entry => filter === "all" || entry.repeat === (filter === "repeat"));
    if (!entries.some(entry => entry.id === state.selectedResult)) state.selectedResult = entries[0].id;
    focus = `[data-filter="${filter}"]`;
  } else if (replay) {
    const entry = results.find(item => item.id === replay);
    openAttempt(entry.caseId, "history", entry);
  } else if (deviceButton) {
    state.device = deviceButton;
    focus = `[data-device-button="${deviceButton}"]`;
  } else if (action === "language") {
    state.lang = state.lang === "es" ? "en" : "es";
    focus = '[data-action="language"]';
  } else if (action === "list") {
    state.panel = "list";
    focus = '[aria-current="true"]';
  } else if (action === "choose" && state.selectedCase !== "viewpoint") openAttempt(state.selectedCase, "cases");
  else if (action === "start") start();
  else if (action === "back-attempt" || action === "cancel-generation") {
    clearTimeout(state.timer);
    state.timer = null;
    state.view = state.attempt.from;
    state.panel = "detail";
    focus = ".detail h2";
  } else if (action === "guide") {
    state.guideFrom = state.view;
    state.view = "guide";
  } else if (action === "close-guide") state.view = state.guideFrom;
  else if (action === "enter") state.view = "active";
  else if (action === "reread") state.view = "reread";
  else if (action === "save") {
    state.active.saved = new Date().toISOString();
    state.active.saveKind = "manual";
    focus = '[data-action="save"]';
  } else return;
  render(focus);
});

render();
