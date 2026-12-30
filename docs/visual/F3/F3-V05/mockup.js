const text = {
  es: {
    mockup: "Mockup conceptual", title: "Interrogatorio", context: "El último brindis · Entrevista de muestra",
    pc: "PC", android: "Android horizontal", portrait: "Retrato conceptual", studies: "Ver expresiones",
    portraitTitle: "Estudios de expresión", diagram: "Esquema de expresión",
    portraitNote: "El retrato base muestra una expresión neutra. El esquema ensaya las variantes de cejas, ojos y boca.",
    closeGallery: "Cerrar muestras", interviewee: "Interlocutor",
    neutral: "Neutral", cordial: "Cordial", worried: "Preocupación", annoyed: "Molestia", surprised: "Sorpresa",
    history: "Historial", questions: "Preguntar", evidence: "Evidencia", topic: "Tema",
    strategy: "Estrategia", cordialTone: "Cordial", analytical: "Analítica", empathetic: "Empática", direct: "Confrontativa",
    reception: "Recepción", hallway: "Vestíbulo", record: "Registro de entrega",
    receptionQ: "¿Qué recuerda de la recepción?", hallwayQ: "¿Qué pudo observar desde el vestíbulo?",
    recordQ: "¿Reconoce este registro de entrega?",
    asked: "Pregunta", statement: "Declaración", summary: "Resumen de entrevista", note: "Nota del jugador",
    notePlaceholder: "Anotar en el historial", saveNote: "Guardar nota", quoteSource: "Fuente · Entrevista de muestra",
    evidenceSource: "Fuente · Copia de recepción", evidenceTitle: "Registro de entrega · Copia de recepción",
    evidenceData: "Registro disponible en el expediente de muestra.",
    present: "Presentar evidencia", presented: "Evidencia presentada",
    ask: "Hacer pregunta", end: "Cerrar sesión", start: "Iniciar sesión", restart: "Nueva sesión",
    sampleCost: "Inicio de muestra · 1 acción", sessionCost: "Coste de inicio · 1 acción por sesión",
    turns: "Intervenciones disponibles", spent: "Acciones de sesión", limit: "Hasta 3 intervenciones",
    idle: "Inicia una sesión para preguntar o presentar evidencia.",
    ended: "Sesión agotada. Puedes iniciar otra.", preparing: "Antes de iniciar",
    active: "Sesión en curso", questionContext: "Selecciona un tema y una estrategia.",
    evidenceContext: "Elige un documento descubierto antes de presentarlo.",
    responseEvidence: "Reconozco el formato de la copia. No vi quién la dejó en recepción.",
    summaryLine: "La entrevista recoge lo que la persona dice recordar de la recepción.",
  },
  en: {
    mockup: "Concept mockup", title: "Interview", context: "The Last Toast · Sample interview",
    pc: "PC", android: "Android landscape", portrait: "Concept portrait", studies: "View expressions",
    portraitTitle: "Expression studies", diagram: "Expression diagram",
    portraitNote: "The base portrait shows a neutral expression. The diagram explores eyebrow, eye and mouth variations.",
    closeGallery: "Close studies", interviewee: "Interviewee",
    neutral: "Neutral", cordial: "Cordial", worried: "Worried", annoyed: "Annoyed", surprised: "Surprised",
    history: "History", questions: "Ask", evidence: "Evidence", topic: "Topic",
    strategy: "Approach", cordialTone: "Cordial", analytical: "Analytical", empathetic: "Empathetic", direct: "Confrontational",
    reception: "Reception", hallway: "Entrance hall", record: "Delivery record",
    receptionQ: "What do you remember about the reception?", hallwayQ: "What could you see from the entrance hall?",
    recordQ: "Do you recognize this delivery record?",
    asked: "Question", statement: "Statement", summary: "Interview summary", note: "Player note",
    notePlaceholder: "Write a note for the history", saveNote: "Save note", quoteSource: "Source · Sample interview",
    evidenceSource: "Source · Reception copy", evidenceTitle: "Delivery record · Reception copy",
    evidenceData: "Record available in the sample case file.",
    present: "Present evidence", presented: "Evidence presented",
    ask: "Ask question", end: "End session", start: "Start session", restart: "New session",
    sampleCost: "Sample start · 1 action", sessionCost: "Starting cost · 1 action per session",
    turns: "Interventions remaining", spent: "Session actions", limit: "Up to 3 interventions",
    idle: "Start a session to ask questions or present evidence.",
    ended: "Session used up. You can start another.", preparing: "Before you start",
    active: "Session in progress", questionContext: "Choose a topic and an approach.",
    evidenceContext: "Choose a discovered document before presenting it.",
    responseEvidence: "I recognize the copy’s format. I did not see who left it at reception.",
    summaryLine: "The interview records what the person says they remember about the reception.",
  },
};

const profiles = {
  beatriz: {
    name: "Beatriz Molina", role: ["Directora financiera", "Finance director"],
    portrait: "retratos/beatriz-molina.png",
    answers: {
      reception: ["En recepción saludé a los invitados. Desde allí no veía el interior de las habitaciones.",
        "I greeted guests at reception. From there I could not see inside the rooms."],
      hallway: ["Compartí el vestíbulo con otras personas. Recuerdo su presencia, pero no sus movimientos.",
        "I shared the entrance hall with other people. I remember their presence, but not where they went."],
      record: ["La copia muestra el encabezado habitual. No puedo confirmar quién la completó.",
        "The copy has the usual heading. I cannot confirm who filled it in."],
    },
  },
  gabriel: {
    name: "Gabriel Torres", role: ["Cofundador", "Co-founder"],
    portrait: "retratos/gabriel-torres.png",
    answers: {
      reception: ["Recuerdo el ruido de la recepción. No podría indicar de dónde venía cada voz.",
        "I remember the noise at reception. I could not say where each voice came from."],
      hallway: ["Había gente en el vestíbulo. No presté atención a lo que hacía cada persona.",
        "There were people in the entrance hall. I was not paying attention to what each person did."],
      record: ["He visto copias de ese tipo en recepción. Esta no la había leído.",
        "I have seen copies like that at reception. I had not read this one."],
    },
  },
};

const params = new URLSearchParams(location.search);
let mode = params.get("view") === "android" || (params.get("view") !== "pc" && innerWidth <= 1000)
  ? "android" : "pc";
let language = params.get("lang") === "en" ? "en" : "es";
let person = params.get("person") === "gabriel" ? "gabriel" : "beatriz";
let desktopTab = "questions";
let mobileTab = ["history", "questions", "evidence"].includes(params.get("panel"))
  ? params.get("panel") : "history";
let galleryOpen = params.get("gallery") === "1";
let galleryReturn = false;
let status = "";
let scrollToLatest = false;
let nextFocusKey = "";
const limit = 3;
const moods = ["neutral", "cordial", "worried", "annoyed", "surprised"];
const reviewMood = moods.includes(params.get("mood")) ? params.get("mood") : "neutral";
const strategies = ["cordialTone", "analytical", "empathetic", "direct"];
const states = Object.fromEntries(Object.keys(profiles).map(id => {
  const active = params.get("session") === "active" && id === person;
  return [id, {
    mood: id === person && galleryOpen ? reviewMood : "neutral", active, used: 0, sessions: active ? 1 : 0, topic: "reception",
    strategy: "cordialTone", shownEvidence: false,
    history: [{ type: "statement", topic: "reception" }, { type: "summary" }],
  }];
}));

const app = document.querySelector("#mockup");
const t = key => text[language][key];
const localized = values => values[language === "es" ? 0 : 1];
const state = () => states[person];
const pressed = value => String(Boolean(value));
const disabled = value => value ? " disabled" : "";
const escapeText = value => String(value).replace(/[&<>"']/g, char => ({
  "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;",
})[char]);

function button(key, action, label, options = "") {
  return `<button type="button" data-key="${key}" data-action="${action}"${options}>${label}</button>`;
}

function chooser(value, action, entries) {
  return entries.map(key => button(`${action}-${key}`, `${action}:${key}`, t(key),
    ` aria-pressed="${pressed(key === value)}"`)).join("");
}

function header() {
  const session = state();
  return `<header>
    <div class="preview">
      <div><span class="brand">Murdokus</span><span class="muted">${t("mockup")}</span></div>
      <div class="toolbar">
        ${button("gallery", "gallery", t("studies"), ' aria-haspopup="dialog"')}
        ${chooser(mode, "mode", ["pc", "android"])}
        ${["es", "en"].map(lang => button(`lang-${lang}`, `lang:${lang}`, lang.toUpperCase(),
          ` aria-pressed="${pressed(language === lang)}"`)).join("")}
      </div>
    </div>
    <div class="masthead">
      <div><h1>${t("title")}</h1><p class="muted">${t("context")}</p></div>
      <section class="session" aria-label="${t(session.active ? "active" : "preparing")}">
        <div>
          <strong class="tabular" aria-live="polite">${session.active ? `${limit - session.used} / ${limit} · ${t("turns")}` : t("sampleCost")}</strong>
          <p class="muted tabular">${session.active ? `${t("spent")} · ${session.sessions} · ${t("sessionCost")}` : t("limit")}</p>
        </div>
        <div class="controls">${session.active
          ? button("session", "end", t("end"))
          : button("session", "start", t(session.sessions ? "restart" : "start"), ' class="primary"')}</div>
      </section>
    </div>
  </header>`;
}

function portrait() {
  const current = profiles[person];
  return `<figure class="portrait" data-person="${person}">
    <img src="${current.portrait}" alt="${t("portrait")} · ${current.name}" width="1254" height="1254">
    <figcaption>${t("portrait")}</figcaption>
  </figure>`;
}

function expressionStudy() {
  const mood = state().mood;
  return `<figure class="expression-study" data-emotion="${mood}">
    <div aria-hidden="true" class="diagram ${mood}">
      <i class="brow left"></i><i class="brow right"></i><i class="eye left"></i><i class="eye right"></i><i class="mouth"></i>
    </div>
    <figcaption>${t("diagram")} · ${t(mood)}</figcaption>
  </figure>`;
}

function profile() {
  const current = profiles[person];
  return `<section class="profile" aria-label="${t("interviewee")}">
    ${portrait()}
    <div class="profile-body">
      <h2 id="interviewee-name">${current.name}</h2><p class="muted" id="interviewee-role">${localized(current.role)}</p>
      <label>${t("interviewee")}
        <select data-key="person" data-select="person">
          ${Object.entries(profiles).map(([id, choice]) => `<option value="${id}"${id === person ? " selected" : ""}>${choice.name}</option>`).join("")}
        </select>
      </label>
    </div>
  </section>`;
}

function entryMarkup(entry) {
  let contents;
  switch (entry.type) {
    case "statement": {
      const current = profiles[person];
      const answer = entry.topic === "evidence" ? t("responseEvidence") : localized(current.answers[entry.topic]);
      contents = `
        ${entry.topic !== "evidence" ? `<p class="muted">${t("asked")} · ${t(entry.topic + "Q")}</p>` : ""}
        <blockquote>“${answer}”</blockquote>
        <p class="muted">${current.name} · ${t("quoteSource")}${entry.strategy ? " · " + t(entry.strategy) : ""}</p>`;
      break;
    }
    case "evidence":
      contents = `<p>${t("evidenceTitle")}</p><p class="muted">${t("evidenceSource")}</p>`;
      break;
    case "note":
      contents = `<p>${escapeText(entry.note)}</p>`;
      break;
    default:
      contents = `<p>${t("summaryLine")}</p>`;
  }
  return `<article class="record ${entry.type}">
    <strong class="kind">${t(entry.type === "evidence" ? "presented" : entry.type)}</strong>
    ${contents}
  </article>`;
}

function historyBody() {
  return `<div class="history-body" aria-live="polite">${state().history.map(entryMarkup).join("")}</div>
    <form class="note-form">
      <input data-key="note-text" name="note" maxlength="160" aria-label="${t("note")}" placeholder="${t("notePlaceholder")}">
      <button type="submit" data-key="save-note">${t("saveNote")}</button>
    </form>`;
}

function historyPanel() {
  return `<section class="history paper" aria-label="${t("history")}">
    <header class="history-header"><h2>${t("history")}</h2></header>
    ${historyBody()}
  </section>`;
}

function questionPanel() {
  const current = state();
  const topics = current.shownEvidence ? ["reception", "hallway", "record"] : ["reception", "hallway"];
  return `<div class="actions-body">
    <h2>${t("topic")}</h2>
    <div class="action-group">${chooser(current.topic, "topic", topics)}</div>
    <h2>${t("strategy")}</h2>
    <div class="action-group strategies">${chooser(current.strategy, "strategy", strategies)}</div>
    <p class="muted context-note">${t(current.active ? "questionContext" : current.used === limit ? "ended" : "idle")}</p>
    ${button("ask", "ask", t("ask"), ' class="primary"' + disabled(!current.active))}
    <p class="status" role="status">${status ? t(status) : ""}</p>
  </div>`;
}

function evidencePanel() {
  const current = state();
  return `<div class="actions-body">
    <h2>${t("evidence")}</h2>
    <div class="proof paper">
      <label>${t("evidenceContext")}
        <select data-key="proof" aria-label="${t("evidence")}"><option>${t("evidenceTitle")}</option></select>
      </label>
      <p class="muted">${t("evidenceSource")}</p>
    </div>
    <p class="muted context-note">${t(current.active ? "evidenceData" : current.used === limit ? "ended" : "idle")}</p>
    ${button("present", "present", t("present"), ' class="primary"' + disabled(!current.active))}
    <p class="status" role="status">${status ? t(status) : ""}</p>
  </div>`;
}

function actionsPanel() {
  const mobile = mode === "android";
  const tab = mobile ? mobileTab : desktopTab;
  const tabs = mobile ? ["history", "questions", "evidence"] : ["questions", "evidence"];
  const body = { history: historyBody, questions: questionPanel, evidence: evidencePanel }[tab];
  return `<section class="actions${tab === "history" ? " paper" : ""}" aria-label="${t(tab)}">
    <nav aria-label="${t("title")}">${chooser(tab, "tab", tabs)}</nav>
    ${body()}
  </section>`;
}

function gallery() {
  return `<dialog class="figure-dialog" aria-labelledby="gallery-title">
    <div class="panel-title">
      <h2 id="gallery-title">${t("portraitTitle")}</h2>
      ${button("gallery-close", "gallery-close", t("closeGallery"))}
    </div>
    <div class="portrait-studies">${portrait()}${expressionStudy()}</div>
    <p class="muted">${t("portraitNote")}</p>
    <div class="toolbar">${chooser(state().mood, "mood", moods)}</div>
  </dialog>`;
}

function render() {
  document.documentElement.lang = language;
  const key = document.activeElement?.dataset.key;
  const historyTop = app.querySelector(".history-body")?.scrollTop ?? 0;
  const actionTop = app.querySelector(".actions-body")?.scrollTop ?? 0;
  app.className = `site ${mode === "android" ? "mobile" : "desktop"}`;
  app.innerHTML = header() + `<div class="layout">${profile()}${mode === "pc" ? historyPanel() : ""}${actionsPanel()}</div>` + gallery();
  const history = app.querySelector(".history-body");
  if (history) {
    history.scrollTop = scrollToLatest ? history.scrollHeight : historyTop;
    scrollToLatest = false;
  }
  const actions = app.querySelector(".actions-body");
  if (actions) actions.scrollTop = actionTop;
  const dialog = app.querySelector("dialog");
  if (galleryOpen) {
    dialog.showModal();
    dialog.addEventListener("cancel", event => {
      event.preventDefault();
      galleryOpen = false;
      galleryReturn = true;
      render();
    });
  }
  if (galleryReturn) {
    app.querySelector('[data-key="gallery"]').focus({ preventScroll: true });
    galleryReturn = false;
  } else if (nextFocusKey) {
    app.querySelector(`[data-key="${nextFocusKey}"]`)?.focus({ preventScroll: true });
    nextFocusKey = "";
  } else if (key) {
    app.querySelector(`[data-key="${key}"]`)?.focus({ preventScroll: true });
  }
}

function respond(isEvidence) {
  const current = state();
  if (!current.active || current.used >= limit) return;
  if (isEvidence) {
    current.history.push({ type: "evidence" });
    current.shownEvidence = true;
  }
  current.history.push({ type: "statement", topic: isEvidence ? "evidence" : current.topic, strategy: current.strategy });
  current.used += 1;
  current.active = current.used < limit;
  status = current.active ? "" : "ended";
  mobileTab = "history";
  if (mode === "android") nextFocusKey = "tab-history";
  else if (!current.active) nextFocusKey = "session";
  scrollToLatest = true;
}

app.addEventListener("click", event => {
  const control = event.target.closest("[data-action]");
  if (!control || control.disabled) return;
  const [action, value] = control.dataset.action.split(":");
  const current = state();
  status = "";
  switch (action) {
    case "mode": mode = value; break;
    case "lang": language = value; break;
    case "tab":
      if (mode === "android") mobileTab = value;
      else desktopTab = value;
      break;
    case "topic": current.topic = value; break;
    case "strategy": current.strategy = value; break;
    case "start":
      current.sessions += 1;
      current.used = 0;
      current.active = true;
      break;
    case "end": current.active = false; break;
    case "ask": respond(false); break;
    case "present": respond(true); break;
    case "gallery": galleryOpen = true; break;
    case "gallery-close": galleryOpen = false; galleryReturn = true; break;
    case "mood": current.mood = value; break;
  }
  render();
});

app.addEventListener("change", event => {
  if (event.target.dataset.select !== "person") return;
  person = event.target.value;
  status = "";
  render();
});

app.addEventListener("submit", event => {
  if (!event.target.classList.contains("note-form")) return;
  event.preventDefault();
  const note = new FormData(event.target).get("note").trim();
  if (!note) return;
  state().history.push({ type: "note", note });
  scrollToLatest = true;
  render();
});

render();
