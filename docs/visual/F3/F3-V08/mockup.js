const query = new URLSearchParams(location.search);
const state = {
  lang: query.get("lang") === "en" ? "en" : "es",
  device: query.get("device") === "android" ? "android" : "pc",
  phase: "draft",
  panel: "main",
  report: "timeline",
  instant: "early",
  complete: false,
  support: "full",
  draft: { culprit: "ada", moment: "interval", place: "glass", method: "poison", motive: "" },
  snapshot: null,
};

const root = document.querySelector("#mockup");
const confirmDialog = document.querySelector("#confirm");
const l = (es, en) => state.lang === "en" ? en : es;

const fields = {
  culprit: [["ada", ["Ada Ríos", "Ada Ríos"]], ["nicolas", ["Nicolás Vidal", "Nicolás Vidal"]]],
  moment: [["interval", ["18:10–18:20", "18:10–18:20"]], ["early", ["18:05", "18:05"]]],
  place: [["glass", ["Invernadero", "Greenhouse"]], ["gallery", ["Galería", "Gallery"]]],
  method: [["poison", ["Intoxicación", "Poisoning"]], ["fall", ["Caída", "Fall"]]],
  motive: [["ledger", ["Ocultar la alteración de un registro", "Conceal an alteration to a record"]],
    ["rivalry", ["Rivalidad personal", "Personal rivalry"]]],
};

function fieldName(key) {
  return {
    culprit: l("Culpable", "Culprit"), moment: l("Momento o intervalo", "Time or interval"),
    place: l("Lugar", "Location"), method: l("Método", "Method"), motive: l("Motivo", "Motive"),
  }[key];
}

function labelValue(key, value) {
  if (!value) return key === "culprit" ? l("No acusar", "Make no accusation") : l("Desconocido", "Unknown");
  return l(...fields[key].find(([id]) => id === value)[1]);
}

const outcomeNames = {
  complete: ["Resolución completa", "Full resolution"],
  partial: ["Resolución parcial", "Partial resolution"],
  insufficient: ["Acusación insuficiente", "Insufficient accusation"],
  incorrect: ["Acusación errónea", "Incorrect accusation"],
  unresolved: ["Caso sin resolver", "Case unresolved"],
};

// These numbers illustrate report layout for five sample outcomes.
const scores = {
  complete: [40, 18, 12, 4, 4, 2],
  partial: [34, 18, 12, 4, 4, 2],
  insufficient: [26, 18, 6, 4, 4, 0],
  incorrect: [18, 18, 12, 4, 4, 0],
  unresolved: [18, 18, 12, 4, 4, 0],
};

function dossierLink() {
  return `../F3-V06/mockup.html?device=${state.device}&amp;lang=${state.lang}`;
}

function mast() {
  const heading = state.phase === "draft" ? l("Veredicto", "Verdict")
    : state.phase === "public" ? l("Exposición", "Case presentation") : l("Informe de cierre", "Closing report");
  return `<header class="mast">
    <div><p class="case">${l("El sobre del invernadero · Caso de muestra", "The Greenhouse Envelope · Sample case")}</p>
    <h1 tabindex="-1">${heading}</h1></div>
    <div class="modes" role="group" aria-label="${l("Formato e idioma", "Layout and language")}">
      <button data-device-button="pc" aria-pressed="${state.device === "pc"}">PC</button>
      <button data-device-button="android" aria-pressed="${state.device === "android"}">${l("Android horizontal", "Android landscape")}</button>
      <button data-action="lang" aria-label="${l("Cambiar a inglés", "Switch to Spanish")}">${l("EN", "ES")}</button>
    </div>
  </header>`;
}

function readiness() {
  return `<aside class="rail" aria-label="${l("Preparación del caso", "Case readiness")}">
    <h2>${l("Preparación", "Readiness")}</h2>
    <p class="board-progress">${state.complete ? l("2 de 2 tableros completos", "2 of 2 boards complete")
      : l("1 de 2 tableros completos", "1 of 2 boards complete")}</p>
    <ul>
      <li><strong>18:05</strong> · ${l("Completo", "Complete")}<span>${l("8 de 8 fichas requeridas", "8 of 8 required pieces")}</span></li>
      <li><strong>18:15</strong> · <strong ${state.complete ? "" : 'class="problem"'}>${state.complete
        ? l("Completo", "Complete") : l("Por completar", "Incomplete")}</strong>
        <span>${state.complete ? l("8 de 8 fichas requeridas", "8 of 8 required pieces") : l("7 de 8 fichas requeridas", "7 of 8 required pieces")}</span></li>
    </ul>
    <p>${l("Víctima opcional · Acertijo secundario pendiente", "Optional victim · Side puzzle outstanding")}</p>
    <details id="sample-controls" ${state.complete ? "" : "open"}>
      <summary>${l("Controles de la muestra", "Sample controls")}</summary>
      <button data-action="board">${state.complete ? l("Simular tablero incompleto", "Simulate an incomplete board")
        : l("Completar tablero de muestra", "Complete sample board")}</button>
      <button data-action="support" aria-pressed="${state.support === "limited"}">${l("Simular menos evidencias", "Simulate fewer discoveries")}</button>
      <p>${state.support === "full" ? l("3 evidencias descubiertas en la muestra.", "3 pieces of evidence discovered in the sample.")
        : l("1 evidencia descubierta en la muestra.", "1 piece of evidence discovered in the sample.")}</p>
    </details>
  </aside>`;
}

function draftMarkup() {
  return `<div class="split" data-panel="${state.panel}">
    <section class="paper" aria-labelledby="draft-title">
      <h2 id="draft-title" tabindex="-1">${l("Conclusiones del caso", "Case conclusions")}</h2>
      <p>${l("Al confirmar, se comprobará qué conclusiones respaldan las evidencias descubiertas.",
        "When you confirm, discovered evidence will be checked against your conclusions.")}</p>
      <div class="form">
        ${Object.keys(fields).map(key => `<label><span>${fieldName(key)}</span>
          <select data-field="${key}">
            ${["", ...fields[key].map(([value]) => value)].map(value =>
              `<option value="${value}" ${value === state.draft[key] ? "selected" : ""}>${labelValue(key, value)}</option>`).join("")}
          </select></label>`).join("")}
      </div>
    </section>
    ${readiness()}
  </div>
  <footer class="footer">
    <div class="actions">
      <a class="button" href="${dossierLink()}" target="_blank" rel="noopener">${l("Ver ejemplo de expediente ↗", "View sample case file ↗")}</a>
      <button class="panel-switch" data-action="panel">${state.panel === "main" ? l("Ver preparación", "See readiness") : l("Ver conclusiones", "See conclusions")}</button>
    </div>
    <p>${state.complete ? l("Revisión sin coste", "Review is free") : l("Completa los tableros para continuar.", "Complete the boards to continue.")}</p>
    <button class="primary" data-action="review" ${state.complete ? "" : "disabled"}>${l("Revisar veredicto", "Review verdict")}</button>
  </footer>`;
}

function showConfirmation() {
  if (!state.complete || state.snapshot) return;
  confirmDialog.setAttribute("aria-labelledby", "confirm-title");
  confirmDialog.innerHTML = `<h2 id="confirm-title">${l("Confirmar veredicto", "Confirm verdict")}</h2>
    <p>${l("El veredicto es definitivo. Se guardarán las conclusiones y las evidencias descubiertas en este momento.",
      "The verdict is final. Your conclusions and currently discovered evidence will be recorded.")}</p>
    <dl>${Object.keys(fields).map(key => `<div><dt>${fieldName(key)}</dt><dd>${labelValue(key, state.draft[key])}</dd></div>`).join("")}</dl>
    <div class="actions">
      <button data-action="cancel" autofocus>${l("Volver al borrador", "Back to draft")}</button>
      <button class="primary" data-action="confirm">${l("Confirmar definitivamente", "Confirm final verdict")}</button>
    </div>`;
  confirmDialog.showModal();
}

function confirmVerdict() {
  if (!state.complete || state.snapshot || !confirmDialog.open) return;
  const draft = Object.freeze({ ...state.draft });
  const evidence = Object.freeze(state.support === "full"
    ? ["inspection", "register", "receipt"] : ["inspection"]);
  const sufficient = evidence.includes("register") && evidence.includes("receipt");
  const allFields = draft.moment === "interval" && draft.place === "glass"
    && draft.method === "poison" && draft.motive === "ledger";
  let outcome = "unresolved";
  if (draft.culprit && draft.culprit !== "ada") outcome = "incorrect";
  else if (draft.culprit && !sufficient) outcome = "insufficient";
  else if (draft.culprit) outcome = allFields ? "complete" : "partial";
  state.snapshot = Object.freeze({ draft, evidence, outcome });
  confirmDialog.close();
  state.phase = "public";
  state.panel = "main";
}

function publicMarkup() {
  const { draft, evidence } = state.snapshot;
  const disclosed = {
    inspection: l("Acta de inspección del invernadero", "Greenhouse inspection report"),
    register: l("Registro de acceso", "Access register"),
    receipt: l("Acuse de custodia del sobre", "Envelope custody receipt"),
  };
  return `<div class="split" data-panel="${state.panel}">
    <section class="paper" aria-labelledby="public-title">
      <span class="scope public">${l("Exposición pública", "Public presentation")}</span>
      <h2 id="public-title" tabindex="-1">${l("Reunión de cierre", "Closing meeting")}</h2>
      <div class="statement">
        <p>${draft.culprit ? l(`Mi acusación señala a ${labelValue("culprit", draft.culprit)}.`,
          `My accusation names ${labelValue("culprit", draft.culprit)}.`)
          : l("Cierro la investigación sin formular una acusación.", "I am closing the investigation without an accusation.")}</p>
        <p>${l("Estas son las conclusiones que dejo asentadas.", "These are the conclusions I am putting on record.")}</p>
      </div>
      <section class="findings"><h3>${l("Conclusiones comunicadas", "Conclusions communicated")}</h3>
        <ul>${Object.keys(fields).filter(key => key !== "culprit").map(key =>
          `<li><strong>${fieldName(key)}</strong> · ${labelValue(key, draft[key])}</li>`).join("")}</ul>
      </section>
    </section>
    <aside class="rail" aria-labelledby="disclosed-title">
      <h2 id="disclosed-title" tabindex="-1">${l("Fuentes comunicables", "Sources available for disclosure")}</h2>
      <ul>${evidence.map(id => `<li>${disclosed[id]}</li>`).join("")}</ul>
      <p>${l("La reunión recoge las conclusiones del detective y las fuentes comunicables al grupo.",
        "The meeting records the detective’s conclusions and the sources that can be shared with the group.")}</p>
    </aside>
  </div>
  <footer class="footer"><div class="actions">
    <button class="panel-switch" data-action="panel">${state.panel === "main" ? l("Ver fuentes", "See sources") : l("Ver exposición", "See presentation")}</button>
    ${state.reportOpened ? `<button data-action="back-report">${l("Volver al informe", "Back to report")}</button>` : ""}
    </div><button class="primary" data-action="reveal">${l("Abrir revelación privada", "Open private reveal")}</button></footer>`;
}

function reconstruction() {
  return `<span class="scope private">${l("Solo para el jugador", "Player only")}</span>
    <h2 tabindex="-1">${l("Cronología real", "Actual timeline")}</h2>
    <div class="report">
      <ol class="timeline">
        <li><time>18:05</time><p><strong>${l("Clara León · Galería", "Clara León · Gallery")}</strong><br>
          ${l("La víctima recoge el sobre sellado.", "The victim collects the sealed envelope.")}</p></li>
        <li><time>18:15</time><p><strong>${l("Clara León · Invernadero", "Clara León · Greenhouse")}</strong><br>
          ${l("Ada Ríos entra y se produce la intoxicación.", "Ada Ríos enters and the poisoning takes place.")}</p></li>
        <li><time>18:25</time><p><strong>${l("Nicolás Vidal · Vestíbulo", "Nicolás Vidal · Entrance hall")}</strong><br>
          ${l("Se registra el primer aviso tras el hallazgo.", "The first alert is logged after the discovery.")}</p></li>
      </ol>
      <aside class="annotation"><h3>${l("Contradicción y motivo", "Contradiction and motive")}</h3>
        <p>${l("Ada afirmó haber permanecido en la galería. El registro de acceso y el acuse sitúan su paso por el invernadero en el intervalo investigado.",
          "Ada said she stayed in the gallery. The access register and the receipt place her in the greenhouse during the interval under investigation.")}</p>
        <p><strong>${l("Secreto reservado", "Confidential secret")}</strong> · ${l("El sobre conservaba la copia previa a la alteración del registro.",
          "The envelope held the copy made before the record was altered.")}</p>
      </aside>
    </div>`;
}

const positions = {
  early: { time: "18:05", draft: "C4", actual: "D4" },
  late: { time: "18:15", draft: "", actual: "G6" },
};

function board(title, coordinate, truth) {
  const cells = Array.from({ length: 81 }, (_, index) => {
    const column = "ABCDEFGHI"[index % 9];
    const row = Math.floor(index / 9) + 1;
    const marked = column + row === coordinate;
    return `<span class="cell${marked ? truth ? " actual" : " hypothesis" : ""}">${marked ? "CL" : ""}</span>`;
  }).join("");
  return `<figure class="board-card"><figcaption>${title}</figcaption>
    <div class="board" aria-hidden="true">${cells}</div>
    <p>${coordinate ? `Clara León · ${coordinate}` : l("Ficha de víctima sin colocar", "Victim piece not placed")}</p></figure>`;
}

function comparison() {
  const boardSample = positions[state.instant];
  return `<div class="comparison-layout">
    <div>
      <span class="scope private">${l("Solo para el jugador", "Player only")}</span>
      <h2 tabindex="-1">${l("Comparación de tableros", "Board comparison")}</h2>
      <div class="actions">
        ${Object.entries(positions).map(([id, position]) => `<button data-instant="${id}" aria-pressed="${state.instant === id}">${position.time}</button>`).join("")}
      </div>
    </div>
    <div class="boards">
      ${board(l("Tu hipótesis", "Your hypothesis"), boardSample.draft, false)}
      ${board(l("Reconstrucción real", "Actual reconstruction"), boardSample.actual, true)}
    </div>
  </div>`;
}

function result() {
  const { outcome } = state.snapshot;
  const labels = [
    l("Veredicto", "Verdict"), l("Posiciones", "Positions"), l("Evidencias", "Evidence"),
    l("Secundarios", "Side objectives"), l("Conducta", "Conduct"), l("Eficiencia", "Efficiency"),
  ];
  const weights = [40, 25, 15, 10, 5, 5];
  const points = scores[outcome];
  const total = points.reduce((sum, value) => sum + value, 0);
  const reasons = {
    complete: l("La acusación está respaldada y los cinco campos coinciden.", "The accusation is supported and all five fields match."),
    partial: l("La acusación está respaldada. Quedaron campos por determinar o corregir.", "The accusation is supported. Some fields still need to be determined or corrected."),
    insufficient: l("Identificaste a la responsable. Las evidencias descubiertas al confirmar son insuficientes para sostener la acusación.", "You identified the culprit. The evidence discovered at confirmation is insufficient to support the accusation."),
    incorrect: l("La persona acusada no coincide con la responsable de la reconstrucción.", "The accused person differs from the culprit in the reconstruction."),
    unresolved: l("El cierre no incluye una acusación.", "The closing verdict contains no accusation."),
  };
  return `<span class="scope private">${l("Solo para el jugador", "Player only")}</span>
    <h2 tabindex="-1">${l("Resultado del caso", "Case outcome")}</h2>
    <div class="report">
      <div><h3 data-outcome="${outcome}">${l(...outcomeNames[outcome])}</h3><p>${reasons[outcome]}</p></div>
      <section class="annotation score-card"><div class="score-head">
        <h3>${l("Puntuación de muestra", "Sample score")}</h3>
        <p class="score" data-score="${total}">${total} / 100</p></div>
        <dl class="score-list">${labels.map((label, index) =>
          `<div><dt>${label}</dt><dd>${points[index]} / ${weights[index]}</dd></div>`).join("")}</dl>
        <p>${l("9 acciones · 1 ayuda", "9 actions · 1 hint")}</p>
      </section>
    </div>`;
}

function epilogue() {
  return `<span class="scope public">${l("Epílogo público", "Public epilogue")}</span>
    <h2 tabindex="-1">${l("Después de la reunión", "After the meeting")}</h2>
    <div class="statement"><p>${state.snapshot.draft.culprit
      ? l("Los asistentes se dispersaron. Nicolás permaneció en el vestíbulo hasta que el detective cerró el acta.",
        "The guests dispersed. Nicolás stayed in the entrance hall until the detective closed the report.")
      : l("Nicolás se despidió en el vestíbulo. El acta consignó el cierre sin acusación.",
        "Nicolás said goodbye in the entrance hall. The report recorded a closure without accusation.")}</p></div>`;
}

function reportMarkup() {
  const tabs = [
    ["timeline", l("Cronología real", "Actual timeline"), reconstruction],
    ["boards", l("Tableros", "Boards"), comparison],
    ["result", l("Resultado", "Outcome"), result],
    ["epilogue", l("Epílogo", "Epilogue"), epilogue],
  ];
  return `<div class="private-work">
    <nav class="tabs" aria-label="${l("Informe", "Report")}">${tabs.map(([id, label]) =>
      `<button data-report="${id}" aria-pressed="${state.report === id}">${label}</button>`).join("")}</nav>
    <article class="paper report-content">${tabs.find(([id]) => id === state.report)[2]()}</article>
  </div>
  <footer class="footer"><button data-action="public">${l("Volver a la exposición pública", "Back to public presentation")}</button>
    <p>${l("El veredicto está confirmado.", "The verdict is final.")}</p></footer>`;
}

function render(focus) {
  document.documentElement.lang = state.lang;
  document.title = `${l("Veredicto", "Verdict")} · ${l("El sobre del invernadero", "The Greenhouse Envelope")}`;
  const content = state.phase === "draft" ? draftMarkup() : state.phase === "public" ? publicMarkup() : reportMarkup();
  root.innerHTML = `<div class="frame" data-device="${state.device}">${mast()}${content}</div>`;
  if (focus) root.querySelector(focus)?.focus();
}

root.addEventListener("change", event => {
  const field = event.target.dataset.field;
  if (field && !state.snapshot) state.draft[field] = event.target.value;
});

document.addEventListener("click", event => {
  const button = event.target.closest("button");
  if (!button) return;
  const { action, report, deviceButton, instant } = button.dataset;
  if (action === "review") { showConfirmation(); return; }
  if (action === "cancel") { confirmDialog.close(); return; }
  if (action === "confirm") { confirmVerdict(); render("h1"); return; }
  let focus = action ? `[data-action="${action}"]` : "";
  const sampleOpen = root.querySelector("#sample-controls")?.open;
  if (action === "board" && !state.snapshot) state.complete = !state.complete;
  else if (action === "support" && !state.snapshot) state.support = state.support === "full" ? "limited" : "full";
  else if (action === "panel") state.panel = state.panel === "main" ? "rail" : "main";
  else if (action === "lang") state.lang = state.lang === "es" ? "en" : "es";
  else if ((action === "reveal" || action === "back-report") && state.snapshot) {
    state.phase = "report";
    state.reportOpened = true;
    focus = ".report-content h2";
  } else if (action === "public" && state.snapshot) {
    state.phase = "public";
    state.panel = "main";
    focus = "#public-title";
  } else if (deviceButton) {
    state.device = deviceButton;
    focus = `[data-device-button="${deviceButton}"]`;
  } else if (report && state.snapshot) {
    state.report = report;
    focus = `[data-report="${report}"]`;
  } else if (instant && state.snapshot) {
    state.instant = instant;
    focus = `[data-instant="${instant}"]`;
  } else return;

  render();
  const details = root.querySelector("#sample-controls");
  if (details && sampleOpen !== undefined) details.open = sampleOpen;
  root.querySelector(focus)?.focus();
});

render();
