const words = {
  es: {
    caseName: "El último brindis · Caso de muestra", file: "Expediente", timeline: "Cronología",
    pc: "PC", android: "Android horizontal", language: "Idioma", format: "Formato",
    search: "Buscar en el expediente", filters: "Filtros", clear: "Limpiar filtros",
    person: "Persona", place: "Lugar", moment: "Momento", kind: "Tipo", reading: "Lectura",
    all: "Todos", unread: "Por leer", read: "Leído", favorites: "Favoritos",
    fact: "Hecho conocido", statement: "Declaración", hypothesis: "Hipótesis",
    items: "entradas visibles", undated: "Sin hora atribuida", hall: "Vestíbulo", reception: "Recepción",
    observed: "Hora de inspección", mentioned: "Hora mencionada", proposed: "Hora propuesta",
    noTime: "Sin hora atribuida", source: "Procedencia", evidence: "Contenido de la evidencia",
    attribution: "Afirmación atribuida", inference: "Propuesta del jugador", back: "‹ Volver a la lista",
    timelineBack: "‹ Volver a cronología", openBoard: "Consultar tablero 9×9 ↗",
    empty: "Ninguna entrada coincide con los filtros.", notes: "Nota del jugador",
    notePrompt: "Añade una nota", save: "Guardar nota", saved: "Nota guardada en esta sesión.",
    favorite: "Marcar favorito", unfavorite: "Quitar favorito", openSource: "Abrir origen de muestra ↗",
    connections: "Conexiones y etiquetas", link: "Conectar entrada", choose: "Elegir entrada",
    pickLink: "Entrada relacionada", remove: "Quitar conexión", tag: "Etiqueta del jugador", saveTag: "Guardar etiqueta",
    compare: "Comparar valores de las copias",
    comparison: "El campo «Hora de entrega» contiene 17:20 en la versión A y 17:45 en la versión B. Son valores incompatibles para el mismo campo de un registro.",
  },
  en: {
    caseName: "The Last Toast · Sample case", file: "Case file", timeline: "Timeline",
    pc: "PC", android: "Android landscape", language: "Language", format: "Layout",
    search: "Search the case file", filters: "Filters", clear: "Clear filters",
    person: "Person", place: "Place", moment: "Time", kind: "Type", reading: "Reading status",
    all: "All", unread: "Unread", read: "Read", favorites: "Favorites",
    fact: "Known fact", statement: "Statement", hypothesis: "Hypothesis",
    items: "visible entries", undated: "No attributed time", hall: "Entrance hall", reception: "Reception",
    observed: "Inspection time", mentioned: "Time mentioned", proposed: "Proposed time",
    noTime: "No attributed time", source: "Provenance", evidence: "Evidence content",
    attribution: "Attributed claim", inference: "Player’s proposal", back: "‹ Back to list",
    timelineBack: "‹ Back to timeline", openBoard: "Open the 9×9 board ↗",
    empty: "No entries match the filters.", notes: "Player note",
    notePrompt: "Add a note", save: "Save note", saved: "Note saved for this session.",
    favorite: "Add to favorites", unfavorite: "Remove favorite", openSource: "Open sample source ↗",
    connections: "Links and tags", link: "Link entry", choose: "Choose an entry",
    pickLink: "Related entry", remove: "Remove link", tag: "Player tag", saveTag: "Save tag",
    compare: "Compare the copies’ values",
    comparison: "The delivery time field contains 17:20 in version A and 17:45 in version B. These are incompatible values for the same field of a record.",
  },
};

const origins = {
  map: "../F3-V03/mockup.html?zone=Z05&panel=room",
  table: "../F3-V04/mockup.html?tool=compare",
  interview: "../F3-V05/mockup.html?panel=history",
};

// Only illustrative records available to the player belong in this collection.
const records = [
  {
    id: "P-01", kind: "fact", place: "hall", moment: "17:10", timing: "observed", origin: "map",
    title: ["Paso por el vestíbulo", "Passage through the entrance hall"],
    source: ["Exploración · Inspección del acceso", "Exploration · Access inspection"],
    claim: ["Durante la inspección de muestra, el paso del vestíbulo estaba abierto.",
      "During the sample inspection, the entrance hall passage was open."],
  },
  {
    id: "P-02", kind: "statement", person: "Beatriz Molina", place: "reception", moment: "17:20",
    timing: "mentioned", origin: "interview", profile: "beatriz",
    title: ["Recuerdo de Beatriz", "Beatriz’s recollection"],
    source: ["Interrogatorio · Beatriz Molina", "Interview · Beatriz Molina"],
    claim: ["«Hacia las 17:20 saludé a los invitados en recepción».",
      "“Around 17:20 I greeted guests at reception.”"],
  },
  {
    id: "P-03", kind: "statement", person: "Gabriel Torres", place: "hall", moment: "17:20",
    timing: "mentioned", origin: "interview", profile: "gabriel",
    title: ["Recuerdo de Gabriel", "Gabriel’s recollection"],
    source: ["Interrogatorio · Gabriel Torres", "Interview · Gabriel Torres"],
    claim: ["«Hacia las 17:20 había gente en el vestíbulo. No presté atención a lo que hacía cada persona».",
      "“Around 17:20 there were people in the entrance hall. I was not paying attention to what each person did.”"],
  },
  {
    id: "H-01", kind: "hypothesis", place: "hall", moment: "17:20", timing: "proposed",
    title: ["Un posible paso por el vestíbulo", "A possible route through the entrance hall"],
    source: ["Apuntes · Hipótesis de muestra", "Notebook · Sample hypothesis"],
    claim: ["Quizá alguien pasó de recepción al vestíbulo hacia las 17:20.",
      "Someone may have moved from reception to the entrance hall around 17:20."],
  },
  {
    id: "P-04", kind: "fact", place: "reception", origin: "table",
    title: ["Dos versiones del registro de entrega", "Two versions of the delivery record"],
    source: ["Mesa de investigación · Comparación de versiones", "Investigation desk · Version comparison"],
    claim: ["La versión A consigna 17:20 y la versión B consigna 17:45 en el campo «Hora de entrega».",
      "Version A shows 17:20 and version B shows 17:45 in the delivery time field."],
  },
];

const params = new URLSearchParams(location.search);
const state = {
  lang: params.get("lang") === "en" ? "en" : "es",
  device: params.get("device") === "android" ? "android" : "pc",
  view: params.get("view") === "timeline" ? "timeline" : "file",
  panel: params.get("panel") === "detail" ? "detail" : "list",
  selected: records.some(record => record.id === params.get("entry")) ? params.get("entry") : "P-04",
  filtersOpen: false,
  search: "",
  filters: { person: "", place: "", moment: "", kind: "", reading: "" },
  read: new Set(),
  favorites: new Set(),
  notes: new Map(),
  drafts: new Map(),
  tags: new Map(),
  links: new Map(),
};

const root = document.querySelector("#mockup");
const t = key => words[state.lang][key];
const localized = pair => pair[state.lang === "en" ? 1 : 0];
const special = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" };
const escape = value => String(value).replace(/[&<>"']/g, char => special[char]);
const normalize = value => value.normalize("NFD").replace(/\p{Diacritic}/gu, "").toLowerCase();
const find = id => records.find(record => record.id === id);
const markRead = () => state.read.add(state.selected);
const isCompact = () => state.device === "android" || matchMedia("(max-width: 900px)").matches;

const filterOptions = {
  person: [["Beatriz Molina", "Beatriz Molina"], ["Gabriel Torres", "Gabriel Torres"]],
  place: ["hall", "reception"],
  moment: [["17:10", "17:10"], ["17:20", "17:20"], "undated"],
  kind: ["fact", "statement", "hypothesis"],
  reading: ["unread", "read", "favorites"],
};

function visibleRecords() {
  const { person, place, moment, kind, reading } = state.filters;
  const terms = normalize(state.search).trim().split(/\s+/).filter(Boolean);
  return records.filter(record => {
    const searchText = normalize([
      record.id, ...record.title, ...record.source, ...record.claim, record.person,
      record.moment, words.es[record.place], words.en[record.place], state.tags.get(record.id),
    ].join(" "));
    return terms.every(term => searchText.includes(term))
      && (!person || record.person === person)
      && (!place || record.place === place)
      && (!moment || (record.moment || "undated") === moment)
      && (!kind || record.kind === kind)
      && (reading !== "unread" || !state.read.has(record.id))
      && (reading !== "read" || state.read.has(record.id))
      && (reading !== "favorites" || state.favorites.has(record.id));
  });
}

function filterMarkup(key, options) {
  return `<label>${t(key)}
    <select data-filter="${key}">
      <option value="">${t("all")}</option>
      ${options.map(option => {
        const [value, label] = Array.isArray(option) ? option : [option, t(option)];
        return `<option value="${value}" ${state.filters[key] === value ? "selected" : ""}>${label}</option>`;
      }).join("")}
    </select>
  </label>`;
}

function recordMarkup(record, timeline) {
  const indicator = timeline && record.timing ? t(record.timing) : "";
  return `<button class="record" type="button" data-entry="${record.id}" data-kind="${record.kind}"
    aria-current="${state.selected === record.id}">
    <span class="row-top"><span class="tag">${t(record.kind)}</span>
      ${indicator ? `<span>${indicator}</span>` : ""}
      ${!state.read.has(record.id) ? `<span>${t("unread")}</span>` : ""}
      ${state.favorites.has(record.id) ? `<span aria-label="${t("favorites")}">★</span>` : ""}
    </span>
    <span class="row-title">${localized(record.title)}</span>
    <span class="row-source">${localized(record.source)}</span>
  </button>`;
}

function renderIndex() {
  const list = root.querySelector(".records");
  const scroll = list.scrollTop;
  const visible = visibleRecords();
  root.querySelector(".count").textContent = `${visible.length} ${t("items")}`;

  if (!visible.length) {
    list.innerHTML = `<p>${t("empty")}</p>`;
  } else if (state.view === "file") {
    list.innerHTML = visible.map(record => recordMarkup(record, false)).join("");
  } else {
    const moments = [...new Set(visible.map(record => record.moment || "undated"))].sort();
    list.innerHTML = moments.map(moment => `<section class="time-group">
      <h3 class="moment">${moment === "undated" ? t("undated") : `<time datetime="${moment}">${moment}</time>`}</h3>
      ${visible.filter(record => (record.moment || "undated") === moment)
        .map(record => recordMarkup(record, true)).join("")}
    </section>`).join("");
  }
  list.scrollTop = scroll;
}

function renderDetail() {
  const detail = root.querySelector(".paper");
  const record = find(state.selected);
  const favorite = state.favorites.has(record.id);
  const connections = state.links.get(record.id) || new Set();
  const options = records.filter(candidate => candidate.id !== record.id && !connections.has(candidate.id));
  const context = `view=${state.device}&amp;lang=${state.lang}`;
  const profile = record.profile ? `&amp;person=${record.profile}` : "";
  const source = record.origin ? `${origins[record.origin]}&amp;${context}${profile}` : "";
  const draft = state.drafts.get(record.id) ?? state.notes.get(record.id) ?? "";
  const headings = { fact: "evidence", statement: "attribution", hypothesis: "inference" };

  detail.innerHTML = `
    <div class="detail-top">
      <span><span class="tag ${record.kind}">${t(record.kind)}</span><span class="record-id">${record.id}</span></span>
      <div class="detail-actions">
        <button class="back" data-action="back">${t(state.view === "timeline" ? "timelineBack" : "back")}</button>
        <button data-action="favorite" aria-pressed="${favorite}">${favorite ? "★" : "☆"} ${t(favorite ? "unfavorite" : "favorite")}</button>
      </div>
    </div>
    <h2 tabindex="-1">${localized(record.title)}</h2>
    <dl class="metadata">
      <div><dt>${t("source")}</dt><dd>${localized(record.source)}</dd></div>
      <div><dt>${t("moment")}</dt><dd>${record.moment ? `${record.moment} · ${t(record.timing)}` : t("noTime")}</dd></div>
      <div><dt>${t("place")}</dt><dd>${t(record.place)}</dd></div>
    </dl>
    <div class="entry">
      <section class="claim" data-kind="${record.kind}">
        <h3>${t(headings[record.kind])}</h3><p>${localized(record.claim)}</p>
        ${record.id === "P-04" ? `<details class="comparison">
          <summary>${t("compare")}</summary><p>${t("comparison")}</p>
        </details>` : ""}
      </section>
      <section class="notes">
        <h3 id="note-title">${t("notes")}</h3>
        <form data-form="note">
          <textarea id="note" aria-labelledby="note-title" rows="2" maxlength="700" placeholder="${t("notePrompt")}">${escape(draft)}</textarea>
          <button type="submit">${t("save")}</button>
        </form>
        <p class="note-status" role="status"></p>
        ${source ? `<a class="source-link" href="${source}" target="_blank" rel="noopener">${t("openSource")}</a>` : ""}
        ${record.origin === "map" ? `<a class="source-link" href="../F3-V02/mockup.html?${context}" target="_blank" rel="noopener">${t("openBoard")}</a>` : ""}
      </section>
    </div>
    <details class="connections">
      <summary>${t("connections")}</summary>
      ${Array.from(connections, id => `<div>
        <button data-entry="${id}">${localized(find(id).title)}</button>
        <button data-remove="${id}" aria-label="${t("remove")} · ${localized(find(id).title)}">${t("remove")}</button>
      </div>`).join("")}
      ${options.length ? `<form data-form="link">
        <label>${t("pickLink")} <select name="related" required>
          <option value="">${t("choose")}</option>
          ${options.map(candidate => `<option value="${candidate.id}">${localized(candidate.title)}</option>`).join("")}
        </select></label>
        <button type="submit">${t("link")}</button>
      </form>` : ""}
      <form data-form="tag">
        <label>${t("tag")} <input name="tag" maxlength="45" value="${escape(state.tags.get(record.id) || "")}"></label>
        <button type="submit">${t("saveTag")}</button>
      </form>
    </details>`;
}

function render() {
  document.documentElement.lang = state.lang;
  document.title = `${t(state.view)} · ${t("caseName")}`;
  const filterCount = Object.values(state.filters).filter(Boolean).length;
  root.innerHTML = `<div class="workspace" data-device="${state.device}">
    <header class="mast">
      <div><p class="case-name">${t("caseName")}</p><h1>${t(state.view)}</h1></div>
      <div class="settings" role="group" aria-label="${t("format")}">
        <button data-device-button="pc" aria-pressed="${state.device === "pc"}">${t("pc")}</button>
        <button data-device-button="android" aria-pressed="${state.device === "android"}">${t("android")}</button>
        <button data-action="language" aria-label="${t("language")}: ${state.lang === "es" ? "English" : "Español"}">${state.lang === "es" ? "EN" : "ES"}</button>
      </div>
    </header>
    <div class="toolbar">
      <nav class="views">
        <button data-view="file" aria-pressed="${state.view === "file"}">${t("file")}</button>
        <button data-view="timeline" aria-pressed="${state.view === "timeline"}">${t("timeline")}</button>
      </nav>
    </div>
    <div class="layout" data-panel="${state.panel}">
      <section class="index" aria-label="${t(state.view)}">
        <div class="index-head">
          <input class="search" type="search" aria-label="${t("search")}" placeholder="${t("search")}" value="${escape(state.search)}">
          <button data-action="filters" aria-expanded="${state.filtersOpen}" aria-controls="filters">${t("filters")}${filterCount ? ` (${filterCount})` : ""}</button>
        </div>
        <div id="filters" class="filters" ${state.filtersOpen ? "" : "hidden"}>
          ${Object.entries(filterOptions).map(([key, options]) => filterMarkup(key, options)).join("")}
          <button data-action="clear">${t("clear")}</button>
        </div>
        <p class="count" role="status"></p>
        <div class="records"></div>
      </section>
      <article class="paper"></article>
    </div>
  </div>`;
  renderIndex();
  renderDetail();
}

function setPanel(panel) {
  state.panel = panel;
  root.querySelector(".layout").dataset.panel = panel;
}

root.addEventListener("input", event => {
  if (event.target.matches(".search")) {
    state.search = event.target.value;
    renderIndex();
  } else if (event.target.matches("#note")) {
    state.drafts.set(state.selected, event.target.value);
    root.querySelector(".note-status").textContent = "";
  }
});

root.addEventListener("change", event => {
  const key = event.target.dataset.filter;
  if (!key) return;
  state.filters[key] = event.target.value;
  const filterCount = Object.values(state.filters).filter(Boolean).length;
  root.querySelector('[data-action="filters"]').textContent = `${t("filters")}${filterCount ? ` (${filterCount})` : ""}`;
  renderIndex();
});

root.addEventListener("click", event => {
  const button = event.target.closest("button");
  if (!button || button.type === "submit" && button.form) return;
  const { entry, action, view, deviceButton, remove } = button.dataset;

  if (entry) {
    state.selected = entry;
    markRead();
    setPanel("detail");
    renderIndex();
    renderDetail();
    root.querySelector("h2").focus();
    root.querySelector(".paper").scrollTop = 0;
  } else if (view || deviceButton || action === "language" || action === "clear") {
    if (view) {
      state.view = view;
      state.panel = "list";
    }
    if (deviceButton) {
      state.device = deviceButton;
      if (!isCompact()) markRead();
    }
    if (action === "language") state.lang = state.lang === "es" ? "en" : "es";
    if (action === "clear") Object.keys(state.filters).forEach(key => { state.filters[key] = ""; });
    const focus = view ? `[data-view="${view}"]` : deviceButton ? `[data-device-button="${deviceButton}"]` : `[data-action="${action}"]`;
    render();
    root.querySelector(focus).focus();
  } else if (action === "filters") {
    state.filtersOpen = !state.filtersOpen;
    root.querySelector("#filters").hidden = !state.filtersOpen;
    button.setAttribute("aria-expanded", state.filtersOpen);
  } else if (action === "back") {
    setPanel("list");
    (root.querySelector(`.record[data-entry="${state.selected}"]`) || root.querySelector(".search")).focus();
  } else if (action === "favorite") {
    if (state.favorites.has(state.selected)) state.favorites.delete(state.selected);
    else state.favorites.add(state.selected);
    const favorite = state.favorites.has(state.selected);
    button.setAttribute("aria-pressed", favorite);
    button.textContent = `${favorite ? "★" : "☆"} ${t(favorite ? "unfavorite" : "favorite")}`;
    renderIndex();
  } else if (remove) {
    state.links.get(state.selected).delete(remove);
    refreshConnections();
  }
});

function refreshConnections() {
  const paper = root.querySelector(".paper");
  const scroll = paper.scrollTop;
  renderDetail();
  const connections = paper.querySelector(".connections");
  connections.open = true;
  paper.scrollTop = scroll;
  connections.querySelector("summary").focus();
}

root.addEventListener("submit", event => {
  event.preventDefault();
  const form = event.target;
  if (form.dataset.form === "note") {
    state.notes.set(state.selected, form.querySelector("#note").value);
    state.drafts.delete(state.selected);
    root.querySelector(".note-status").textContent = t("saved");
  } else if (form.dataset.form === "tag") {
    state.tags.set(state.selected, form.elements.tag.value.trim());
    renderIndex();
    refreshConnections();
  } else if (form.dataset.form === "link") {
    const links = state.links.get(state.selected) || new Set();
    const related = form.elements.related.value;
    if (related && related !== state.selected && find(related)) {
      links.add(related);
      state.links.set(state.selected, links);
      refreshConnections();
    }
  }
});

if (state.panel === "detail" || !isCompact()) markRead();
render();
