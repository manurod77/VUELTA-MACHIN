<title>Dark Empaths Clave Circular</title>
<meta name="claude:viewport-fit-sides" content="cover">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@400;500&family=Michroma&family=IBM+Plex+Sans:wght@400;500;600&family=Cinzel:wght@400;500&display=swap">
<style>
/* Layout: cuadrante circular a la izquierda (un anillo por instrumento), panel de control a la derecha; en móvil se apila. */
:root {
  --bg: #070a12;
  --panel: #0d1424;
  --panel-2: #121b30;
  --line: #26345a;
  --fg: #e9edf5;
  --muted: #8897b4;
  --accent: #f2c14e;
  --accent-ink: #1a1405;
  --font-display: "Michroma", "Eurostile", "Arial Black", sans-serif;
  --font-body: "IBM Plex Sans", system-ui, sans-serif;
  --font-mono: "IBM Plex Mono", ui-monospace, Menlo, monospace;
  color-scheme: dark;
}
* { box-sizing: border-box; }
html, body { background: var(--bg); }
body {
  margin: 0;
  color: var(--fg);
  font-family: var(--font-body);
  font-size: 14px;
  padding-block: 20px 32px;
  padding-left: max(16px, env(safe-area-inset-left, 0px));
  padding-right: max(16px, env(safe-area-inset-right, 0px));
}
.wrap { max-width: 1080px; margin: 0 auto; display: grid; gap: 20px; }
header { display: flex; flex-wrap: wrap; align-items: baseline; justify-content: space-between; gap: 8px 24px; }
h1 { font-family: var(--font-display); font-weight: 400; font-size: 22px; letter-spacing: 0.06em; margin: 0; text-transform: uppercase; }
header p { margin: 0; color: var(--muted); font-family: var(--font-mono); font-size: 12px; }
.main { display: grid; grid-template-columns: minmax(0, 1fr) 380px; gap: 20px; align-items: start; }
@media (max-width: 860px) { .main { grid-template-columns: minmax(0, 1fr); } }
.dial { position: relative; width: 100%; aspect-ratio: 1 / 1; max-width: 100%; background: radial-gradient(circle at 50% 50%, #0d1628 0%, var(--bg) 72%); border: 1px solid var(--line); border-radius: 6px; }
.dial canvas { position: absolute; inset: 0; width: 100%; height: 100%; touch-action: manipulation; cursor: pointer; }
.panel { display: grid; gap: 14px; min-width: 0; }
.block { background: var(--panel); border: 1px solid var(--line); border-radius: 6px; padding: 14px; display: grid; gap: 12px; min-width: 0; }
.label { font-family: var(--font-mono); font-size: 11px; letter-spacing: 0.12em; text-transform: uppercase; color: var(--muted); }
.row { display: flex; align-items: center; gap: 10px; min-width: 0; }
.row.wrap-row { flex-wrap: wrap; }
button, select {
  font: inherit; color: var(--fg); background: var(--panel-2); border: 1px solid var(--line);
  border-radius: 4px; padding: 8px 12px; cursor: pointer; min-height: 36px;
}
button:hover, select:hover { border-color: var(--muted); }
button:disabled { opacity: 0.5; cursor: default; }
button:focus-visible, select:focus-visible, input:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }
#play { background: var(--accent); color: var(--accent-ink); border-color: var(--accent); font-weight: 600; min-width: 112px; letter-spacing: 0.04em; }
#play[aria-pressed="true"] { background: transparent; color: var(--accent); }
#play:disabled { background: var(--panel-2); color: var(--muted); border-color: var(--line); }
select { flex: 1; min-width: 0; max-width: 100%; }
.field { display: grid; grid-template-columns: 96px minmax(0, 1fr) 40px; align-items: center; gap: 10px; }
.field span:first-child { color: var(--muted); font-size: 13px; }
.field output { font-family: var(--font-mono); text-align: right; font-variant-numeric: tabular-nums; }
.sel-field { display: grid; grid-template-columns: 96px minmax(0, 1fr); align-items: center; gap: 10px; }
.sel-field span { color: var(--muted); font-size: 13px; }
input[type="range"] { width: 100%; accent-color: var(--accent); margin: 0; }
.check { display: flex; align-items: center; gap: 8px; color: var(--fg); }
.check input { accent-color: var(--accent); width: 16px; height: 16px; margin: 0; }
.tracks { display: grid; gap: 6px; }
.track {
  display: grid; grid-template-columns: 12px minmax(0, 1fr) auto auto; align-items: center; gap: 10px;
  padding: 6px 10px; border: 1px solid var(--line); border-radius: 4px; background: var(--panel-2); cursor: pointer;
}
.track[aria-current="true"] { border-color: var(--tc); box-shadow: inset 0 0 0 1px var(--tc); }
.track .dot { width: 12px; height: 12px; border-radius: 50%; background: var(--tc); }
.track .nm { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.track .info { font-family: var(--font-mono); font-size: 12px; color: var(--muted); font-variant-numeric: tabular-nums; }
.track .mute { min-height: 28px; padding: 2px 8px; font-family: var(--font-mono); font-size: 11px; }
.track .mute[aria-pressed="true"] { background: var(--line); color: var(--muted); }
.track.muted .dot { opacity: 0.3; }
.note { color: var(--muted); font-size: 12px; line-height: 1.5; margin: 0; }
.status { font-family: var(--font-mono); font-size: 12px; line-height: 1.5; color: var(--muted); margin: 0; overflow-wrap: anywhere; }
.status.ok { color: #6ee7b7; }
.status.err { color: #fca5a5; }
input[type="file"] { display: none; }
.brand { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px 24px; padding-bottom: 14px; border-bottom: 1px solid var(--line); }
.lockup { display: flex; align-items: center; gap: 14px; min-width: 0; }
.pisces { width: 34px; height: 34px; flex: none; color: var(--accent); }
.maker { font-family: var(--font-display); font-size: 20px; letter-spacing: 0.18em; text-transform: uppercase; line-height: 1.1; }
.sub { font-family: var(--font-mono); font-size: 11px; letter-spacing: 0.34em; text-transform: uppercase; color: var(--muted); margin-top: 6px; }
.model { text-align: right; display: grid; gap: 4px; }
.model h1 { font-size: 15px; letter-spacing: 0.14em; }
.fw { font-family: var(--font-mono); font-size: 11px; letter-spacing: 0.16em; text-transform: uppercase; color: var(--accent); }
.strip { font-family: var(--font-mono); font-size: 12px; letter-spacing: 0.06em; color: var(--muted); padding: 8px 12px; border: 1px solid var(--line); border-radius: 4px; background: var(--panel); overflow-wrap: anywhere; }
.foot { display: flex; flex-wrap: wrap; align-items: center; gap: 8px 14px; padding-top: 14px; border-top: 1px solid var(--line); font-family: var(--font-mono); font-size: 11px; letter-spacing: 0.14em; text-transform: uppercase; color: var(--muted); }
.foot svg { width: 16px; height: 16px; color: var(--accent); }
@media (max-width: 520px) { .model { text-align: left; } .maker { font-size: 17px; } }
.left { display: grid; gap: 10px; min-width: 0; }
.chips { display: grid; grid-template-columns: repeat(8, minmax(0, 1fr)); gap: 6px; }
.chip { min-width: 0; min-height: 44px; padding: 0; font-family: var(--font-mono); font-weight: 500; }
.chip.empty { color: var(--muted); }
.chip.cur { background: var(--accent); color: var(--accent-ink); border-color: var(--accent); }
.chip.queued { border: 2px dashed var(--accent); }
.songlist { display: grid; gap: 6px; }
.songrow { display: grid; grid-template-columns: 22px minmax(0, 1fr) auto auto; gap: 8px; align-items: center; padding: 6px 8px; border: 1px solid var(--line); border-radius: 4px; background: var(--panel-2); }
.songrow.now { border-color: var(--accent); box-shadow: inset 0 0 0 1px var(--accent); }
.songrow .idx { font-family: var(--font-mono); color: var(--muted); font-size: 12px; }
.songrow select { min-height: 36px; }
.stepper { display: flex; align-items: center; gap: 6px; }
.stepper button { min-width: 36px; padding: 4px 0; }
.stepper output { min-width: 34px; text-align: center; font-family: var(--font-mono); }
.songrow .del { min-width: 36px; padding: 4px 0; }
#sampleName { min-width: 0; flex: 1; }

input[type="text"] { font: inherit; color: var(--fg); background: var(--panel-2); border: 1px solid var(--line); border-radius: 4px; padding: 8px 10px; min-height: 36px; min-width: 0; width: 100%; }
.bh { display: flex; align-items: center; gap: 6px; min-width: 0; }
.bh .label { flex: 1; min-width: 0; overflow-wrap: anywhere; }
.bh button { min-height: 28px; min-width: 28px; padding: 0 6px; font-family: var(--font-mono); font-size: 12px; }
.bh .grip { cursor: grab; touch-action: none; letter-spacing: 0; }
.bb { display: grid; gap: 12px; min-width: 0; }
.block.dragging { opacity: 0.6; outline: 2px dashed var(--accent); }
.tools { display: flex; flex-wrap: wrap; align-items: center; gap: 10px 16px; }
.tool { display: flex; align-items: center; gap: 8px; }
.tool span { font-family: var(--font-mono); font-size: 11px; letter-spacing: 0.12em; text-transform: uppercase; color: var(--muted); }
.tool select { flex: none; }
.packlist { display: grid; gap: 6px; }
.packrow { display: grid; grid-template-columns: minmax(0, 1fr) auto auto; gap: 8px; align-items: center; padding: 6px 8px; border: 1px solid var(--line); border-radius: 4px; background: var(--panel-2); }
.packrow .pn { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.packrow button { min-height: 32px; padding: 4px 10px; }
.main.lay2 { grid-template-columns: minmax(0, 1fr) minmax(0, 1.15fr); }
.main.lay2 .panel { display: block; column-count: 2; column-gap: 14px; }
.main.lay3 { grid-template-columns: minmax(0, 1fr); }
.main.lay3 .left { width: min(100%, 720px); margin: 0 auto; }
.main.lay3 .panel { display: block; column-count: 3; column-gap: 14px; }
.main.lay2 .block, .main.lay3 .block { break-inside: avoid; margin-bottom: 14px; }
@media (max-width: 1100px) { .main.lay3 .panel { column-count: 2; } }
@media (max-width: 860px) {
  .main, .main.lay2, .main.lay3 { grid-template-columns: minmax(0, 1fr); }
  .main.lay2 .panel, .main.lay3 .panel { display: grid; column-count: auto; }
  .main.lay2 .block, .main.lay3 .block { margin-bottom: 0; }
}
.brand { padding: 18px 20px; border: 1px solid var(--line); border-radius: 6px; background-color: var(--panel);
  background-image: linear-gradient(90deg, rgba(5,6,10,0.94) 0%, rgba(5,6,10,0.6) 50%, rgba(5,6,10,0.9) 100%), var(--banner, none);
  background-size: cover, cover; background-position: center, center 30%; }
.maker { font-family: var(--font-brand, var(--font-display)); }
.tline { display: none; height: 2px; border-radius: 2px; background: linear-gradient(90deg, #000 0%, #1d4ed8 34%, #ff2f9e 68%, #ff3b3b 100%); }
:root { --font-brand: var(--font-display); --banner: none; }
html[data-skin="eclipse"], html[data-skin="ruinas"] {
  --bg: #05060a; --panel: rgba(12, 14, 24, 0.84); --panel-2: rgba(24, 28, 46, 0.92); --line: #2a2f48;
  --fg: #e8ebf4; --muted: #8e96b2; --accent: #ff2f9e; --accent-ink: #14020c;
  --font-brand: "Cinzel", "Trajan Pro", Georgia, serif;
}
html[data-skin="ruinas"] { --accent: #ff3b4a; --accent-ink: #160204; }
html[data-skin="eclipse"] { --banner: url("data:image/jpeg;base64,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"); }
html[data-skin="ruinas"] { --banner: url("data:image/jpeg;base64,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"); }
html[data-skin="eclipse"] .tline, html[data-skin="ruinas"] .tline { display: block; }
html[data-skin="eclipse"] .block, html[data-skin="ruinas"] .block,
html[data-skin="eclipse"] .strip, html[data-skin="ruinas"] .strip { backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px); }
html[data-skin="eclipse"] .dial, html[data-skin="ruinas"] .dial { background: radial-gradient(circle at 50% 50%, #0b0c18 0%, var(--bg) 74%); }
html[data-skin="eclipse"] .maker, html[data-skin="ruinas"] .maker { font-weight: 400; letter-spacing: 0.24em; font-size: 24px; }
html[data-skin="eclipse"] .sub, html[data-skin="ruinas"] .sub { letter-spacing: 0.4em; }
html[data-skin="eclipse"] .fw, html[data-skin="ruinas"] .fw { color: var(--accent); }
html[data-skin="eclipse"] .tg, html[data-skin="ruinas"] .tg { color: var(--fg); }

.cap { font-family: var(--font-mono); font-size: 11px; letter-spacing: 0.08em; text-transform: uppercase; color: var(--muted); }
.hint { margin: 0; padding: 8px 10px; border: 1px dashed var(--accent); border-radius: 4px; color: var(--fg); font-size: 12px; line-height: 1.45; }
.hint:empty { display: none; }
.subhead { font-family: var(--font-mono); font-size: 12px; letter-spacing: 0.06em; color: var(--muted); border-top: 1px solid var(--line); padding-top: 12px; }
.subhead b { color: var(--accent); font-size: 14px; }
.songhead, .songrow { grid-template-columns: 22px minmax(0, 1fr) 118px 36px; }
.songhead { display: grid; gap: 8px; padding: 0 8px; font-family: var(--font-mono); font-size: 10px; letter-spacing: 0.1em; text-transform: uppercase; color: var(--muted); }
.songhead span:nth-child(3) { text-align: center; }
.songlist.off { opacity: 0.45; }
.tabs { display: flex; gap: 6px; }
.tabs button { flex: 1; min-height: 38px; }
.tabs button[aria-selected="true"] { border-color: var(--accent); color: var(--fg); box-shadow: inset 0 0 0 1px var(--accent); }
.dial canvas[hidden] { display: none; }
.theory { display: block; width: 100%; max-width: 380px; aspect-ratio: 1 / 1; margin: 0 auto; }
.chords { display: flex; flex-wrap: wrap; gap: 6px; font-family: var(--font-mono); font-size: 13px; }
.chords span { padding: 3px 8px; border: 1px solid var(--line); border-radius: 4px; color: var(--muted); }
.chords span.now { border-color: var(--accent); color: var(--fg); box-shadow: inset 0 0 0 1px var(--accent); }
.bgrid { display: grid; grid-template-columns: repeat(8, minmax(0, 1fr)); gap: 4px; }
.bstep { min-height: 34px; padding: 0; border: 1px solid var(--line); border-radius: 4px; background: var(--panel-2); color: var(--muted); font-family: var(--font-mono); font-size: 11px; cursor: pointer; }
.bstep[data-s="1"] { background: color-mix(in srgb, var(--accent) 45%, var(--panel-2)); color: var(--fg); }
.bstep[data-s="2"] { background: var(--accent); color: #000; font-weight: 700; }
.bstep.beat { border-color: var(--muted); }
.bstep.cur { outline: 2px solid var(--fg); outline-offset: 1px; }
.songblocks { display: flex; flex-wrap: wrap; gap: 6px; padding: 8px; border: 1px solid var(--line); border-radius: 4px; background: var(--panel-2); min-height: 76px; align-content: flex-start; }
.songblocks.off { opacity: 0.45; }
.sblock { --c: #888; position: relative; display: flex; flex-direction: column; justify-content: space-between; height: 64px; padding: 6px 8px 6px; border: 2px solid var(--c); border-radius: 6px; background: color-mix(in srgb, var(--c) 22%, var(--panel)); color: var(--fg); cursor: grab; font: inherit; text-align: left; min-width: 52px; }
.sblock .sl { font-family: var(--font-mono); font-size: 18px; font-weight: 700; line-height: 1; }
.sblock .sr { font-family: var(--font-mono); font-size: 11px; color: var(--muted); }
.sblock .ticks { display: flex; gap: 2px; height: 6px; }
.sblock .ticks i { flex: 1 1 0; min-width: 2px; border-radius: 1px; background: color-mix(in srgb, var(--c) 45%, transparent); }
.sblock .ticks i.on { background: var(--c); }
.sblock.sel { box-shadow: 0 0 0 2px var(--fg); }
.sblock.now { background: color-mix(in srgb, var(--c) 55%, var(--panel)); }
.sblock.over { outline: 2px dashed var(--accent); outline-offset: 2px; }
.sblock .sn { position: absolute; top: 3px; right: 6px; font-family: var(--font-mono); font-size: 10px; color: var(--muted); }
.sbadd { height: 64px; min-width: 52px; border: 2px dashed var(--line); border-radius: 6px; background: transparent; color: var(--muted); font-size: 22px; cursor: pointer; }
.songpal { display: flex; flex-wrap: wrap; gap: 6px; align-items: center; font-family: var(--font-mono); font-size: 11px; color: var(--muted); }
.songpal button { --c: #888; min-width: 34px; min-height: 34px; padding: 2px 0; border: 2px solid var(--c); background: color-mix(in srgb, var(--c) 22%, var(--panel)); color: var(--fg); border-radius: 6px; font-family: var(--font-mono); font-weight: 700; }
.songedit { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; padding: 8px; border: 1px solid var(--line); border-radius: 4px; }
.songedit[hidden] { display: none; }
.songedit .pats { display: flex; gap: 4px; flex-wrap: wrap; }
.songedit .pats button { --c: #888; min-width: 32px; min-height: 32px; padding: 0; border: 2px solid var(--c); background: transparent; color: var(--fg); border-radius: 6px; font-family: var(--font-mono); font-weight: 700; }
.songedit .pats button.on { background: var(--c); color: #000; }
.songedit .mvb button, .songedit .stepper button { min-width: 36px; padding: 4px 0; }
.songedit .mvb { display: flex; gap: 4px; }
.panelB { min-height: 44px; }
.main.dragmode .panelB:not([hidden]) { outline: 2px dashed var(--line); outline-offset: 4px; }
.mv.zz { display: none; }
.main.layL .mv.zz { display: inline-block; }
.wrap.wide { max-width: 1680px; }
.main.layL { grid-template-columns: minmax(420px, 46%) minmax(0, 1fr); }
.main.layL .panel:not([hidden]) { display: block; column-width: 330px; column-gap: 14px; }
.main.layL .block { break-inside: avoid; margin-bottom: 14px; }
@media (max-width: 860px) {
  .main.layL { grid-template-columns: minmax(0, 1fr); }
  .main.layL .panel:not([hidden]) { display: grid; column-width: auto; }
  .main.layL .block { margin-bottom: 0; }
  .wrap.wide { max-width: 1080px; }
}
.lfo { border-top: 1px solid var(--line); margin-top: 8px; padding-top: 6px; }

/* ---- Barra fija y ajustes plegados ---- */
.dock { position: sticky; top: 0; z-index: 40; display: flex; align-items: stretch; gap: 8px; padding: 6px 0; background: color-mix(in srgb, var(--bg) 88%, transparent); -webkit-backdrop-filter: blur(6px); backdrop-filter: blur(6px); }
.dock .strip { flex: 1; margin: 0; display: flex; align-items: center; min-width: 0; }
.dock button { min-width: 44px; min-height: 44px; font-size: 18px; line-height: 1; padding: 0 12px; }
.dockBpm { display: flex; gap: 4px; }
@media (max-width: 640px) { .dock .strip { font-size: 11px; letter-spacing: 0.02em; padding: 4px 8px; } .dock { gap: 6px; } }
details.adv > summary { cursor: pointer; font-family: var(--font-mono); font-size: 11px; letter-spacing: 0.12em; text-transform: uppercase; color: var(--muted); padding: 8px 0; min-height: 32px; }
details.adv[open] > summary { padding-bottom: 10px; }

/* ---- Módulos agrupados por color según su función ---- */
.block[data-id="transport"], .block[data-id="arreglo"] { --g: #d9890b; }
.block[data-id="pistas"], .block[data-id="editar"], .block[data-id="gen"], .block[data-id="mod"] { --g: #0e9fbd; }
.block[data-id="sonido"], .block[data-id="packs"] { --g: #d6336c; }
.block[data-id="bajo"], .block[data-id="arpegio"], .block[data-id="teoria"] { --g: #8b5cf6; }
.block[data-id="midi"], .block[data-id="audio"], .block[data-id="exportar"] { --g: #1fa971; }
.block[data-id="presets"], .block[data-id="biblioteca"] { --g: #6b82a8; }
.block { border-left: 4px solid var(--g, var(--line)); }
.block .label { color: color-mix(in srgb, var(--g, var(--muted)) 78%, var(--muted)); }
</style>

<div class="wrap">
  <header class="brand">
    <div class="lockup">
      <svg class="pisces" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" aria-hidden="true"><path d="M6 3.5C11.5 8 11.5 16 6 20.5"/><path d="M18 3.5C12.5 8 12.5 16 18 20.5"/><path d="M4 12h16"/></svg>
      <div><div class="maker">Dark Empaths</div><div class="sub">Music 4 Machines</div></div>
    </div>
    <div class="model"><h1>Clave Circular</h1><span class="fw">Firmware {{N}}</span></div>
  </header>
  <div class="tline" aria-hidden="true"></div>
  <div class="strip" id="strip" role="status" aria-live="off">FW {{N}}</div>
  <div class="tools">
    <label class="tool" for="skinSel"><span>Skin</span>
      <select id="skinSel"><option value="eclipse">Dark Empaths · Eclipse</option><option value="ruinas">Dark Empaths · Ruinas</option><option value="base">Base</option></select></label>
    <label class="tool" for="layoutSel"><span>Diseño</span>
      <select id="layoutSel"><option value="auto">Automático (según la pantalla)</option><option value="layL">En L · paneles bajo el círculo</option><option value="lay1">Lateral · 1 columna</option><option value="lay2">Lateral · 2 columnas</option><option value="lay3">Círculo arriba · 3 columnas</option></select></label>
    <label class="tool" for="langSel"><span>Idioma</span>
      <select id="langSel"><option value="es">Español</option><option value="en">English</option><option value="pt">Português</option><option value="zh">中文</option><option value="ru">Русский</option></select></label>
    <button id="layoutReset" type="button">Restablecer diseño</button>
  </div>

  <div class="main" id="main">
    <div class="left">
      <div class="tabs" role="tablist"><button type="button" id="tabPerc" role="tab" aria-selected="true">Percusión</button><button type="button" id="tabBass" role="tab" aria-selected="false">Bajo</button></div>
      <div class="dial" id="dial"><canvas id="cv" aria-label="Cuadrante circular del ritmo. Toca un punto para activarlo o desactivarlo."></canvas><canvas id="cvB" hidden aria-label="Cuadrante circular del bajo. Cada anillo es un grado de la escala. Toca un punto para poner la nota de ese paso."></canvas></div>
      <div class="cap" id="dialCap">Patrones: toca una letra para verla y editarla</div>
      <div class="chips" id="chips" role="group" aria-label="Patrones"></div>
      <p class="note" id="patLegend"></p>
      <p class="status" id="songStatus">Detenido.</p>
      <div class="panel panelB" id="panelB" hidden></div>
    </div>

    <div class="panel" id="panel">
      <div class="block" data-id="transport">
        <div class="label">Transporte</div>
        <div class="row">
          <button id="play" type="button" aria-pressed="false">▶ Tocar</button>
          <select id="scene" aria-label="Escena por género"></select>
        </div>
        <label class="check" for="sceneFull"><input id="sceneFull" type="checkbox" checked> Cargar también variaciones, fills e intro en A–H y el arreglo</label>
        <label class="sel-field" for="kitAll"><span>Kit global</span>
          <select id="kitAll"><option value="base">Base (sintético)</option><option value="k808">808</option><option value="k909">909</option><option value="k707">707</option><option value="k606">606</option><option value="linn">LinnDrum</option><option value="cr78">CR-78</option><option value="seco">Seco</option><option value="kebm">EBM potente</option><option value="kidm">IDM glitch</option><option value="kdnb">Drill &amp; bass</option><option value="kper">Peruano</option></select></label>
        <label class="field" for="bpm"><span>Tempo</span><input id="bpm" type="range" min="50" max="200" value="100"><output id="bpmO">100</output></label>
        <label class="field" for="beats"><span>Tiempos/vuelta</span><input id="beats" type="range" min="2" max="8" value="4"><output id="beatsO">4</output></label>
        <label class="field" for="vol"><span>Volumen</span><input id="vol" type="range" min="0" max="100" value="80"><output id="volO">80</output></label>
      </div>

      <div class="block" data-id="arreglo">
        <div class="label">Arreglo (encadenar patrones)</div>
        <label class="sel-field" for="mode"><span>Modo</span>
          <select id="mode"><option value="loop">Bucle: repite el patrón elegido</option><option value="song">Canción: toca la lista en orden</option></select></label>
        <p class="hint" id="songHint"></p>
        <div class="songpal" id="songPal"><span>Añadir bloque:</span></div>
        <div class="songblocks" id="songList"></div>
        <div class="songedit" id="songEdit" hidden>
          <span class="subhead" style="border:0;padding:0" id="songEditT"></span>
          <div class="pats" id="songEditPats"></div>
          <div class="stepper"><button id="sbDec" type="button" aria-label="Menos vueltas">−</button><output id="sbReps">×1</output><button id="sbInc" type="button" aria-label="Más vueltas">+</button></div>
          <div class="mvb"><button id="sbLeft" type="button" aria-label="Mover a la izquierda">←</button><button id="sbRight" type="button" aria-label="Mover a la derecha">→</button><button id="sbDup" type="button">Duplicar</button><button id="sbDel" type="button" aria-label="Quitar bloque">✕</button></div>
        </div>
        <div class="row wrap-row"><button id="songAdd" type="button">+ Sección</button><button id="songClear" type="button">Vaciar lista</button></div>
        <p class="status" id="songSum"></p>
        <p class="note">Cada letra (A–H) es un patrón: un círculo completo con todas sus pistas. Cada bloque es un patrón y su ancho muestra cuántas vueltas dura; los bloques suenan de izquierda a derecha y, al terminar el último, vuelve el primero. Toca una letra para añadir un bloque, toca un bloque para editarlo y arrástralo para cambiar el orden. En modo Bucle suena solo el patrón elegido.</p>
        <div class="subhead">Patrón actual: <b id="curPat">A</b></div>
        <label class="sel-field" for="copyTo"><span>Copiar a</span><select id="copyTo"></select></label>
        <div class="row wrap-row"><button id="copyBtn" type="button">Copiar patrón actual</button><button id="wipe" type="button">Vaciar patrón actual</button></div>
      </div>

      <div class="block" data-id="pistas">
        <div class="label">Pistas (un anillo cada una)</div>
        <div class="tracks" id="tracks"></div>
      </div>

      <div class="block" data-id="editar">
        <div class="label" id="edTitle">Pista seleccionada</div>
        <label class="field" for="steps"><span>Pasos</span><input id="steps" type="range" min="2" max="32" value="16"><output id="stepsO">16</output></label>
        <label class="field" for="pulses"><span>Pulsos</span><input id="pulses" type="range" min="0" max="16" value="5"><output id="pulsesO">5</output></label>
        <label class="field" for="rot"><span>Rotación</span><input id="rot" type="range" min="0" max="15" value="0"><output id="rotO">0</output></label>
        <label class="field" for="note"><span>Nota MIDI</span><input id="note" type="range" min="0" max="127" value="36"><output id="noteO">36</output></label>
        <label class="sel-field" for="tch"><span>Canal MIDI de la pista</span><select id="tch"></select></label>
        <div class="row wrap-row">
          <button id="rand" type="button">Aleatorio</button>
          <button id="clear" type="button">Limpiar</button>
          <button id="testNote" type="button">Probar nota MIDI</button>
        </div>
        <p class="note">Mover Pulsos reparte los golpes de forma euclidiana sobre los pasos. Tocar un punto del anillo lo activa o lo apaga a mano.</p>
      </div>

      <div class="block" data-id="gen">
        <div class="label">Generativo</div>
        <div class="subhead">Pista seleccionada</div>
        <label class="field" for="gProb"><span>Probabilidad</span><input id="gProb" type="range" min="0" max="100" value="100"><output id="gProbO">100</output></label>
        <label class="field" for="gAmt"><span>Intensidad de mutación</span><input id="gAmt" type="range" min="1" max="8" value="2"><output id="gAmtO">2</output></label>
        <label class="check" for="gAnchor"><input id="gAnchor" type="checkbox" checked> Proteger el primer paso</label>
        <div class="row wrap-row"><button id="gMut" type="button">Mutar pista</button><button id="gMutAll" type="button">Mutar todas</button></div>
        <label class="check" for="gEvo"><input id="gEvo" type="checkbox"> Evolucionar mientras suena (el patrón dibujado es el ADN y no se pierde)</label>
        <label class="field" for="gEvoN"><span>Cada (vueltas)</span><input id="gEvoN" type="range" min="1" max="16" value="2"><output id="gEvoNO">2</output></label>
        <label class="sel-field" for="gEvoScope"><span>Aplicar a</span><select id="gEvoScope"><option value="all">Todas las pistas</option><option value="sel">Pista seleccionada</option></select></label>
        <div class="row wrap-row"><button id="gAdopt" type="button">Adoptar la variación actual</button><button id="gPoly" type="button">Polimetría: longitudes distintas</button></div>
        <div class="subhead">Bajo y armonía</div>
        <div class="row wrap-row"><button id="gWalk" type="button">Caminata aleatoria del bajo</button></div>
        <label class="sel-field" for="gTnLen"><span>Acordes</span><select id="gTnLen"><option value="4">4</option><option value="6">6</option><option value="8">8</option></select></label>
        <div class="row wrap-row"><button id="gTonnetz" type="button">Progresión por Tonnetz</button></div>
        <p class="status" id="genStatus"></p>
        <p class="note">La probabilidad hace que cada golpe de la pista suene o no al azar. Mutar mueve golpes a pasos vecinos sin cambiar cuántos son. Evolucionar aplica esa mutación cada cierto número de vueltas sobre una copia: el patrón dibujado queda intacto y la variación se descarta al volver a tocar. La caminata recorre los grados del bajo con pasos pequeños. La progresión por Tonnetz encadena acordes de la escala que comparten dos notas y cierra volviendo al primero. La exportación a MIDI y WAV usa el patrón dibujado, sin probabilidad ni evolución.</p>
      </div>

      <div class="block" data-id="mod">
        <div class="label">Modulación (CC por MIDI)</div>
        <div id="lfoBox"></div>
        <p class="note">Cada LFO envía un controlador (CC) al canal indicado, sincronizado con la vuelta. No cambia el sonido interno. Qué controladores responden depende del aparato: confírmalo en su manual.</p>
      </div>

      <div class="block" data-id="sonido">
        <div class="label" id="sndTitle">Sonido de la pista</div>
        <label class="sel-field" for="kit"><span>Fuente</span>
          <select id="kit"><option value="base">Base (sintético)</option><option value="k808">808</option><option value="k909">909</option><option value="k707">707</option><option value="k606">606</option><option value="linn">LinnDrum</option><option value="cr78">CR-78</option><option value="seco">Seco</option><option value="kebm">EBM potente</option><option value="kidm">IDM glitch</option><option value="kdnb">Drill &amp; bass</option><option value="kper">Peruano</option><option value="sample">Muestra cargada</option></select></label>
        <label class="sel-field" for="smp"><span>Muestra</span><select id="smp"></select></label>
        <div class="row wrap-row">
          <button id="loadBtn" type="button">Cargar muestra…</button>
          <input id="file" type="file" accept="audio/*">
          <span class="status" id="sampleName">Sin muestra</span>
        </div>
        <label class="field" for="tvol"><span>Volumen</span><input id="tvol" type="range" min="0" max="120" value="100"><output id="tvolO">100</output></label>
        <label class="field" for="tpan"><span>Paneo</span><input id="tpan" type="range" min="-100" max="100" value="0"><output id="tpanO">0</output></label>
        <label class="field" for="tpitch"><span>Afinación</span><input id="tpitch" type="range" min="-12" max="12" value="0"><output id="tpitchO">0</output></label>
        <label class="field" for="tdec"><span>Decay</span><input id="tdec" type="range" min="20" max="200" value="100"><output id="tdecO">100</output></label>
        <label class="check" for="trev"><input id="trev" type="checkbox"> Reversa (solo muestras)</label>
        <div class="row wrap-row"><button id="tprobe" type="button">Probar sonido</button></div>
        <p class="note">También puedes arrastrar un archivo de audio sobre un anillo del círculo para asignarlo a esa pista. Afinación en semitonos; Decay en porcentaje (menos de 100 corta la muestra).</p>
      </div>

      <div class="block" data-id="packs">
        <div class="label">Packs de samples</div>
        <div class="row wrap-row">
          <button id="packDir" type="button">Cargar pack (carpeta)…</button>
          <button id="packFiles" type="button">Cargar archivos…</button>
          <input id="packDirIn" type="file" webkitdirectory multiple>
          <input id="packFilesIn" type="file" accept="audio/*" multiple>
        </div>
        <div class="packlist" id="packList"></div>
        <p class="status" id="packStatus">Sin packs cargados.</p>
        <p class="note">Elige una carpeta con tus muestras (wav, mp3, ogg, flac o aiff) o arrástrala sobre el círculo. Cada archivo se asigna a la pista que su nombre sugiere (kick, snare, clap, hat, open hat, conga, cowbell, clave) y puedes corregirlo con el selector Muestra de cada pista. Aplicar cambia todo el kit a ese pack. Los packs quedan guardados en este navegador.</p>
      </div>

      <div class="block" data-id="presets">
        <div class="label">Presets</div>
        <label class="sel-field" for="pname"><span>Nombre</span><input id="pname" type="text" maxlength="60" placeholder="Mi preset"></label>
        <div class="row wrap-row">
          <button id="pSave" type="button">Guardar</button>
          <button id="pExport" type="button">Exportar archivo</button>
          <button id="pImportBtn" type="button">Importar archivo…</button>
          <button id="pShot" type="button">Guardar captura (PNG)</button>
          <input id="pImport" type="file" accept=".json,application/json,.png,image/png">
        </div>
        <label class="sel-field" for="pList"><span>Guardados</span><select id="pList"></select></label>
        <div class="row wrap-row"><button id="pLoad" type="button">Cargar</button><button id="pDel" type="button">Borrar</button></div>
        <div class="row wrap-row"><button id="sesReset" type="button">Empezar sesión de cero</button></div>
        <p class="status" id="sesNote">La sesión se guarda sola en este navegador (patrones, arreglo, sonido de cada pista, mezcla y MIDI) y vuelve al abrir la página.</p>
        <p class="status" id="pStatus">Un preset guarda patrones A–H, arreglo, tempo y el sonido de cada pista. Las muestras se vuelven a enlazar por nombre desde el pack cargado.</p>
      </div>

      <div class="block" data-id="biblioteca">
        <div class="label">Biblioteca de patterns</div>
        <label class="sel-field" for="libName"><span>Nombre</span><input id="libName" type="text" maxlength="60" placeholder="Mi pattern"></label>
        <div class="row wrap-row"><button id="libSave" type="button">Guardar el patrón actual</button></div>
        <label class="sel-field" for="libList"><span>Biblioteca</span><select id="libList"></select></label>
        <label class="sel-field" for="libSlot"><span>Cargar en</span><select id="libSlot"></select></label>
        <label class="check" for="libTempo"><input id="libTempo" type="checkbox"> Aplicar también tempo y compases</label>
        <div class="row wrap-row"><button id="libLoad" type="button">Cargar</button><button id="libDel" type="button">Borrar</button></div>
        <div class="row wrap-row">
          <button id="libExport" type="button">Exportar biblioteca</button>
          <button id="libImportBtn" type="button">Importar…</button>
          <input id="libImport" type="file" accept=".json,application/json">
        </div>
        <p class="status" id="libStatus">Guarda aquí patrones sueltos (las ocho pistas del patrón que estás editando) y cárgalos en cualquier letra A–H, de este o de otro preset. Se guardan en este navegador; exporta el archivo para llevarlos a otro equipo o compartirlos.</p>
      </div>

      <div class="block" data-id="bajo">
        <div class="label">Bajo</div>
        <label class="check" for="bOn"><input id="bOn" type="checkbox"> Activar bajo</label>
        <label class="sel-field" for="bRoot"><span>Tónica</span><select id="bRoot"></select></label>
        <label class="sel-field" for="bOct"><span>Octava</span><select id="bOct"><option value="1">1 (grave)</option><option value="2" selected>2</option><option value="3">3</option></select></label>
        <label class="sel-field" for="bProg"><span>Progresión</span><select id="bProg"></select></label>
        <label class="sel-field" for="bCpc"><span>Vueltas por acorde</span><select id="bCpc"><option value="1">1</option><option value="2">2</option><option value="4">4</option></select></label>
        <p class="status" id="bInfo"></p>
        <label class="sel-field" for="bPat"><span>Patrón del bajo</span><select id="bPat"></select></label>
        <label class="sel-field" for="bSteps"><span>Pasos</span><select id="bSteps"><option>8</option><option>12</option><option selected>16</option><option>24</option><option>32</option></select></label>
        <div class="bgrid" id="bGrid"></div>
        <label class="sel-field" for="bAcc"><span>Acento</span><select id="bAcc"><option value="oct">Sube una octava</option><option value="fifth">Toca la quinta</option></select></label>
        <label class="sel-field" for="bWave"><span>Onda</span><select id="bWave"><option value="saw">Sierra</option><option value="sqr">Cuadrada</option><option value="sub">Sierra + sub</option></select></label>
        <label class="field" for="bCut"><span>Filtro</span><input id="bCut" type="range" min="0" max="100" value="45"></label>
        <label class="field" for="bRes"><span>Resonancia</span><input id="bRes" type="range" min="0" max="100" value="30"></label>
        <label class="field" for="bEnv"><span>Envolvente</span><input id="bEnv" type="range" min="0" max="100" value="60"></label>
        <label class="field" for="bDec"><span>Caída</span><input id="bDec" type="range" min="5" max="100" value="35"></label>
        <label class="field" for="bGlide"><span>Deslizamiento</span><input id="bGlide" type="range" min="0" max="100" value="0"></label>
        <label class="field" for="bVol"><span>Volumen del bajo</span><input id="bVol" type="range" min="0" max="100" value="80"></label>
        <label class="sel-field" for="bCh"><span>Canal MIDI del bajo</span><select id="bCh"></select></label>
        <p class="note">El bajo usa el mismo reloj que las pistas. La progresión avanza una vez por vuelta (o cada 2 o 4 vueltas) y cada nota toma la fundamental del acorde, o la quinta u octava en los pasos acentuados. Toca un paso: apagado, encendido, acento.</p>
      </div>

      <div class="block" data-id="arpegio">
        <div class="label">Arpegiador</div>
        <label class="check" for="aOn"><input id="aOn" type="checkbox"> Activar arpegiador</label>
        <label class="sel-field" for="aPre"><span>Preset de arpegio</span><select id="aPre"></select></label>
        <label class="sel-field" for="aMode"><span>Modo</span><select id="aMode"><option value="up">Subida</option><option value="down">Bajada</option><option value="ud">Sube y baja</option><option value="alt">Alterno</option><option value="rand">Aleatorio</option><option value="cyc">Ciclo de intervalos</option></select></label>
        <label class="sel-field" for="aCyc"><span>Intervalo del ciclo</span><select id="aCyc"><option value="1">Semitono (12 notas)</option><option value="2">Tono entero (6 notas)</option><option value="3">Tercera menor (4 notas)</option><option value="4">Tercera mayor (3 notas)</option><option value="5" selected>Cuarta (12 notas)</option><option value="6">Tritono (2 notas)</option></select></label>
        <label class="sel-field" for="aChord"><span>Acorde</span><select id="aChord"><option value="tri">Tríada</option><option value="sev">Séptima</option><option value="pow">Quinta (power)</option><option value="sus">Suspendido</option><option value="add9">Novena añadida</option><option value="dim">Disminuido</option><option value="dim7">Disminuido 7ª</option><option value="trit">Tritono (díada)</option></select></label>
        <label class="sel-field" for="aSteps"><span>Notas por vuelta</span><select id="aSteps"><option value="8">Corcheas (8)</option><option value="12">Tresillos (12)</option><option value="16" selected>Semicorcheas (16)</option><option value="24">Tresillos rápidos (24)</option><option value="32">Fusas (32)</option></select></label>
        <label class="sel-field" for="aOct"><span>Octavas</span><select id="aOct"><option value="1">1</option><option value="2" selected>2</option><option value="3">3</option></select></label>
        <label class="sel-field" for="aBase"><span>Octava base</span><select id="aBase"><option value="2">2 (grave)</option><option value="3" selected>3</option><option value="4">4</option><option value="5">5 (aguda)</option></select></label>
        <label class="sel-field" for="aRhy"><span>Ritmo</span><select id="aRhy"><option value="all">Todos los pasos</option><option value="cor">Corcheas</option><option value="off">Contratiempos</option><option value="sinc">Sincopado</option><option value="gal">Galope</option></select></label>
        <label class="field" for="aGate"><span>Duración de nota</span><input id="aGate" type="range" min="10" max="100" value="50"></label>
        <label class="sel-field" for="aWave"><span>Onda</span><select id="aWave"><option value="saw">Sierra</option><option value="sqr">Cuadrada</option><option value="tri">Triangular</option></select></label>
        <label class="field" for="aCut"><span>Filtro</span><input id="aCut" type="range" min="0" max="100" value="50"></label>
        <label class="field" for="aRes"><span>Resonancia</span><input id="aRes" type="range" min="0" max="100" value="25"></label>
        <label class="field" for="aEnv"><span>Envolvente</span><input id="aEnv" type="range" min="0" max="100" value="50"></label>
        <label class="field" for="aDec"><span>Caída</span><input id="aDec" type="range" min="5" max="100" value="30"></label>
        <label class="field" for="aVol"><span>Volumen del arpegio</span><input id="aVol" type="range" min="0" max="100" value="60"></label>
        <label class="sel-field" for="aCh"><span>Canal MIDI del arpegio</span><select id="aCh"></select></label>
        <p class="note">Ciclo de intervalos: en vez de recorrer el acorde, el arpegio parte de la raíz del acorde que suena y salta de a un intervalo fijo, plegando las notas dentro de la octava. Con semitono recorre las 12 notas; con tono entero 6; con tercera menor 4 (el disminuido); con tercera mayor 3 (el aumentado); con cuarta las 12 en orden de cuartas; con tritono solo 2.</p>
        <p class="note">El arpegiador usa el mismo reloj y la misma progresión del bajo (tónica y acordes de la pestaña Bajo). Recorre las notas del acorde que suena en cada vuelta. Va por su propio canal MIDI.</p>
      </div>

      <div class="block" data-id="teoria">
        <div class="label">Teoría</div>
        <label class="sel-field" for="bCircle"><span>Círculo</span><select id="bCircle"><option value="chrom">Cromático</option><option value="fifths">De quintas</option><option value="tonnetz">Tonnetz (espejo)</option><option value="liss">Lissajous (afinación)</option><option value="rays">Rayos (ciclos)</option><option value="hex">Hexágonos</option><option value="torus">Toro</option></select></label>
        <label class="check" for="tNeg"><input id="tNeg" type="checkbox"> Espejo (polo negativo)</label>
        <p class="note">Espejo: refleja las notas del bajo y del arpegio sobre el eje que pasa entre la tónica y la quinta (en Do: Do↔Sol, Re↔Fa, Mi↔Mi♭, La↔Si♭). Cambia el sonido interno, la salida MIDI y la exportación. El patrón dibujado no se modifica.</p>
        <label class="sel-field" for="tMode"><span>Temperamento</span><select id="tMode"><option value="eq">Igual (12 por octava)</option><option value="just">Justo (5 límites)</option></select></label>
        <p class="note">El temperamento afina el sonido interno del bajo y del arpegio: igual (12 notas iguales por octava) o justo (razones puras respecto a la tónica del bajo). La salida MIDI no cambia: las notas se envían iguales.</p>
        <canvas class="theory" id="bTheory" aria-label="Círculo de las 12 notas con la escala, el acorde actual y la progresión."></canvas>
        <div class="chords" id="bChords"></div>
        <p class="note">Los puntos llenos son las notas de la escala; el anillo marca la tónica; el triángulo es el acorde que suena; las flechas siguen la progresión.</p>
        <p class="note" id="bRayNote" hidden>Rayos: del centro (la tónica) salen once rayos y cada uno es un ciclo de intervalos: +1 y −1 semitono (cromático), ±2 tonos enteros, ±3 terceras menores, ±4 terceras mayores, ±5 cuartas y quintas, y arriba el tritono. Los puntos siguen cada ciclo hacia afuera. Dorado: cromático y tonos enteros; azul: terceras; verde: cuartas y quintas; rojo: tritono. Las notas de la escala se ven llenas y las del acorde que suena llevan borde blanco. Toca una nota para ponerla de tónica.</p>
        <p class="note" id="bHexNote" hidden>Hexágonos: cada celda es una nota. Los seis vecinos de una celda son su quinta hacia cada lado, su tercera mayor hacia cada lado y su tercera menor hacia cada lado. El color indica el intervalo respecto a la tónica; las notas de la escala se ven llenas y las del acorde que suena llevan borde blanco. Toca una celda para ponerla de tónica.</p>
        <p class="note" id="bTorNote" hidden>Toro: las 12 notas sobre un toro. Una quinta avanza sobre una espiral que da 3 vueltas en un sentido y 1 en el otro y cierra en 12 pasos (la línea dorada); tres terceras mayores cierran una vuelta. El triángulo blanco es el acorde que suena. Toca una nota para ponerla de tónica.</p>
        <p class="note" id="bLissNote" hidden>Lissajous: dos tonos con razón entera trazan una figura cerrada y quieta. Si la afinación se aparta de esa razón, la figura gira; cuanto más rápido gira, más desafinado está el intervalo (la velocidad está ampliada para verla). En igual, las terceras y quintas giran un poco; en justo quedan quietas dentro de la tonalidad, y los acordes de otros grados sí giran. Las cifras son los centésimos de desviación respecto a la razón pura.</p>
        <p class="note" id="bTonNote" hidden>Tonnetz: cada punto es una nota; subir a la derecha es una quinta, hacia arriba a la derecha una tercera mayor y hacia arriba a la izquierda una tercera menor. Cada triángulo es un acorde (apuntando arriba, mayor; abajo, menor). El espejo (R) es el triángulo vecino que comparte una arista: el acorde relativo. Esa reflexión cae sobre un eje de tritono. P es el paralelo y L el acorde líder.</p>
      </div>

      <div class="block" data-id="audio">
        <div class="label">Audio</div>
        <label class="sel-field" for="audOut"><span>Salida general</span><select id="audOut"><option value="">Predeterminada del sistema</option></select></label>
        <div class="row wrap-row"><button id="audScan" type="button">Buscar salidas de audio</button></div>
        <label class="check" for="audSplit"><input id="audSplit" type="checkbox"> Cada pista a su propia salida</label>
        <div id="audTracks"></div>
        <p class="status" id="audStatus">Para sacar el audio hacia otro programa, elige un cable virtual (por ejemplo VB-Cable) como salida. Una salida es un par estéreo: para pistas separadas hace falta un cable virtual por cada una.</p>
      </div>

      <div class="block" data-id="exportar">
        <div class="label">Exportar</div>
        <label class="sel-field" for="expCycles"><span>Vueltas</span><input id="expCycles" type="number" min="1" max="64" step="1" placeholder="auto"></label>
        <div class="row wrap-row">
          <button id="expMidi" type="button">Exportar MIDI (.mid)</button>
          <button id="expWav" type="button">Exportar audio (.wav)</button>
        </div>
        <p class="status" id="expStatus">Exporta lo que suena: en modo arreglo, la canción completa; en bucle, el patrón actual. «auto» = arreglo completo, o 4 vueltas en bucle. El MIDI usa el canal y las notas de la sección MIDI; el audio usa tus muestras y mezcla.</p>
      </div>

      <div class="block" data-id="midi">
        <div class="label">MIDI</div>
        <div class="row wrap-row">
          <button id="midiBtn" type="button">Conectar MIDI</button>
        </div>
        <p class="status" id="midiStatus">MIDI sin conectar.</p>
        <p class="status" id="midiMon"></p>
        <label class="sel-field" for="midiOut"><span>Salida</span><select id="midiOut"><option value="">Sin puertos</option></select></label>
        <label class="sel-field" for="midiCh"><span>Canal</span><select id="midiCh"></select></label>
        <label class="field" for="midiVel"><span>Velocidad</span><input id="midiVel" type="range" min="1" max="127" value="100"><output id="midiVelO">100</output></label>
        <label class="check" for="midiClock"><input id="midiClock" type="checkbox" checked> Enviar reloj, Start y Stop</label>
        <label class="check" for="midiLocal"><input id="midiLocal" type="checkbox" checked> Sonar con el audio interno</label>
        <label class="sel-field" for="midiSync"><span>Sincronía</span>
          <select id="midiSync"><option value="int">Interna (maestro)</option><option value="ext">Externa (sigue el reloj)</option></select></label>
        <label class="sel-field" for="midiIn"><span>Entrada</span><select id="midiIn"><option value="">Sin puertos</option></select></label>
        <div class="row wrap-row"><button id="fmProfile" type="button">Perfil FM-1</button></div>
        <p class="note">Perfil FM-1 (propuesta): busca la salida «FM-1», asigna los canales 1 a 8 a las ocho pistas, el 9 al bajo y el 10 al arpegio, y activa el reloj. Configura esos mismos canales de entrada en el FM-1.</p>
        <div class="row wrap-row"><button id="esxProfile" type="button">Perfil Electribe ESX-1</button></div>
        <p class="note">Perfil Electribe ESX-1 (propuesta): busca una salida llamada «Electribe», «ESX» o «Korg», pone todas las pistas en el canal general 1 y asigna a cada una la nota de batería de fábrica del ESX-1 (pistas 1 a 8: C2, D2, E2, F2, G2, A2, C3, D3, es decir 36, 38, 40, 41, 43, 45, 48, 50). En el ESX-1 el reloj debe estar en «Ext».</p>
        <div class="row wrap-row"><button id="esProfile" type="button">Perfil Electribe Sampler</button></div>
        <p class="note">Perfil Electribe Sampler (propuesta): busca una salida llamada «Electribe», «ESX» o «Korg», asigna los canales 1 a 8 a las ocho pistas (según Korg, la parte n recibe por el canal n) y activa el reloj. En el equipo, el modo de reloj debe ser Ext.MIDI (cable MIDI), Ext.USB (cable USB) o Auto. Pone la nota de cada pista en 60 (C4), la nota por defecto del equipo.</p>
        <div class="row wrap-row"><button id="r3Profile" type="button">Perfil Korg R3</button></div>
        <div class="row wrap-row"><button id="abProfile" type="button">Perfil Ableton Live</button></div>
        <p class="note">Perfil Ableton Live (propuesta): busca un puerto MIDI virtual (loopMIDI, IAC o con «Ableton» en el nombre), manda la percusión por el canal 10, el bajo por el canal 1 y el arpegio por el canal 2, y activa el reloj. En Live, activa Track y Sync en las preferencias MIDI para ese puerto, y en cada pista MIDI elige «MIDI From» con el canal correspondiente. Las notas de la percusión siguen las de cada pista (la rejilla 36–51 del Drum Rack).</p>
        <p class="note">Perfil Korg R3 (propuesta): busca una salida llamada «R3» o «Korg», pone todas las pistas, el bajo y el arpegio en el canal 1 y activa el reloj. En la R3, pon Clock en «Ext MIDI» (o «Auto»), como indica su manual, y ajusta su canal MIDI a 1. El manual consultado no da el canal por defecto: compruébalo en el equipo.</p>
        <p class="note">Notas por defecto: mapa de batería General MIDI (bombo 36, caja 38, clap 39, hi-hat 42 y 46, campana 56, conga 63, clave 75), canal 10. Para Ableton Live: en Windows crea un puerto con loopMIDI; en macOS activa el bus IAC. Luego, en Preferencias → Link, Tempo &amp; MIDI, activa Track en ese puerto (y Sync si usas el reloj).</p>
      </div>
    </div>
  </div>

  <footer class="foot">
    <svg  viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" aria-hidden="true"><path d="M6 3.5C11.5 8 11.5 16 6 20.5"/><path d="M18 3.5C12.5 8 12.5 16 18 20.5"/><path d="M4 12h16"/></svg>
    <span>Dark Empaths · Music 4 Machines</span><span>Clave Circular FW {{N}}</span><span>T_T</span>
  </footer>
</div>

<script>
(function () {
  "use strict";

  /* ---------- Idiomas: es (base), en, pt, zh, ru ---------- */
  var LANGS = ["es", "en", "pt", "zh", "ru"];
  var I18N = { en: {}, pt: {}, zh: {}, ru: {} };
  function R(row) { I18N.en[row[0]] = row[1]; I18N.pt[row[0]] = row[2]; I18N.zh[row[0]] = row[3]; I18N.ru[row[0]] = row[4]; }
  [
  /* Barra de herramientas */
  ["Skin", "Skin", "Skin", "皮肤", "Скин"],
  ["Diseño", "Layout", "Layout", "布局", "Макет"],
  ["Idioma", "Language", "Idioma", "语言", "Язык"],
  ["Lateral · 1 columna", "Side · 1 column", "Lateral · 1 coluna", "侧边 · 1 列", "Сбоку · 1 колонка"],
  ["Lateral · 2 columnas", "Side · 2 columns", "Lateral · 2 colunas", "侧边 · 2 列", "Сбоку · 2 колонки"],
  ["Círculo arriba · 3 columnas", "Circle on top · 3 columns", "Círculo em cima · 3 colunas", "圆环在上 · 3 列", "Круг сверху · 3 колонки"],
  ["Restablecer diseño", "Reset layout", "Restaurar layout", "重置布局", "Сбросить макет"],
  /* Transporte */
  ["Transporte", "Transport", "Transporte", "播放控制", "Транспорт"],
  ["▶ Tocar", "▶ Play", "▶ Tocar", "▶ 播放", "▶ Играть"],
  ["■ Detener", "■ Stop", "■ Parar", "■ 停止", "■ Стоп"],
  ["● Siguiendo", "● Following", "● Seguindo", "● 跟随中", "● Следую"],
  ["Esperando Start", "Waiting for Start", "Aguardando Start", "等待 Start", "Жду Start"],
  ["Kit global", "Global kit", "Kit global", "全局鼓组", "Общий набор"],
  ["Base (sintético)", "Base (synthetic)", "Base (sintético)", "基础(合成)", "Базовый (синтез)"],
  ["Seco", "Dry", "Seco", "干声", "Сухой"],
  ["Tempo", "Tempo", "Andamento", "速度", "Темп"],
  ["Tiempos/vuelta", "Beats/cycle", "Tempos/volta", "每圈拍数", "Долей/круг"],
  ["Volumen", "Volume", "Volume", "音量", "Громкость"],
  ["Escena por género", "Scene by genre", "Cena por gênero", "按风格选择场景", "Сцена по жанру"],
  ["Patrones", "Patterns", "Padrões", "节奏型", "Паттерны"],
  ["Detenido.", "Stopped.", "Parado.", "已停止。", "Остановлено."],
  ["Cuadrante circular del ritmo. Toca un punto para activarlo o desactivarlo.", "Circular rhythm dial. Tap a dot to turn it on or off.", "Mostrador circular do ritmo. Toque num ponto para ligá-lo ou desligá-lo.", "环形节奏盘。点击圆点即可开启或关闭。", "Круговой циферблат ритма. Нажмите на точку, чтобы включить или выключить её."],
  /* Arreglo */
  ["Arreglo (círculos en secuencia)", "Arrangement (circles in sequence)", "Arranjo (círculos em sequência)", "编排(圆环依次播放)", "Аранжировка (круги по порядку)"],
  ["Modo", "Mode", "Modo", "模式", "Режим"],
  ["Un patrón en bucle", "One pattern looping", "Um padrão em loop", "单个节奏型循环", "Один паттерн по кругу"],
  ["Arreglo encadenado", "Chained arrangement", "Arranjo encadeado", "串联编排", "Цепочка аранжировки"],
  ["+ Bloque", "+ Block", "+ Bloco", "+ 区块", "+ Блок"],
  ["Vaciar arreglo", "Clear arrangement", "Limpar arranjo", "清空编排", "Очистить аранжировку"],
  ["Copiar a", "Copy to", "Copiar para", "复制到", "Копировать в"],
  ["Copiar patrón actual", "Copy current pattern", "Copiar padrão atual", "复制当前节奏型", "Копировать текущий паттерн"],
  ["Vaciar patrón actual", "Clear current pattern", "Limpar padrão atual", "清空当前节奏型", "Очистить текущий паттерн"],
  ["Cada letra es un círculo completo con todas las pistas. Toca una letra bajo el círculo para verla y editarla; con el bucle en marcha, el cambio entra al cerrar la vuelta. En el arreglo, cada bloque suena las vueltas indicadas y la secuencia se repite.",
   "Each letter is a full circle with all the tracks. Tap a letter under the circle to view and edit it; while the loop is running, the change takes effect when the cycle ends. In the arrangement, each block plays the indicated number of cycles and the sequence repeats.",
   "Cada letra é um círculo completo com todas as pistas. Toque numa letra sob o círculo para vê-la e editá-la; com o loop em andamento, a mudança entra ao fechar a volta. No arranjo, cada bloco toca as voltas indicadas e a sequência se repete.",
   "每个字母代表一个包含所有音轨的完整圆环。点击圆环下方的字母即可查看和编辑;循环播放时,切换会在当前一圈结束时生效。在编排中,每个区块播放指定的圈数,整个序列会循环重复。",
   "Каждая буква — это целый круг со всеми дорожками. Нажмите на букву под кругом, чтобы увидеть и изменить паттерн; во время зацикленного воспроизведения переход происходит в конце круга. В аранжировке каждый блок играет указанное число кругов, затем последовательность повторяется."],
  ["Patrón {0}", "Pattern {0}", "Padrão {0}", "节奏型 {0}", "Паттерн {0}"],
  ["Patrón del bloque", "Block pattern", "Padrão do bloco", "区块节奏型", "Паттерн блока"],
  ["Menos vueltas", "Fewer cycles", "Menos voltas", "减少圈数", "Меньше кругов"],
  ["Más vueltas", "More cycles", "Mais voltas", "增加圈数", "Больше кругов"],
  ["Quitar bloque", "Remove block", "Remover bloco", "删除区块", "Удалить блок"],
  ["Sin bloques. Agrega uno con + Bloque.", "No blocks. Add one with + Block.", "Sem blocos. Adicione um com + Bloco.", "没有区块。点击“+ 区块”添加。", "Блоков нет. Добавьте блок кнопкой + Блок."],
  ["Detenido · patrón {0}", "Stopped · pattern {0}", "Parado · padrão {0}", "已停止 · 节奏型 {0}", "Остановлено · паттерн {0}"],
  ["Vuelta {0} · sección {1} ({2}, {3}/{4})", "Cycle {0} · section {1} ({2}, {3}/{4})", "Volta {0} · seção {1} ({2}, {3}/{4})", "第 {0} 圈 · 段落 {1}({2},{3}/{4})", "Круг {0} · секция {1} ({2}, {3}/{4})"],
  ["Vuelta {0} · patrón {1}", "Cycle {0} · pattern {1}", "Volta {0} · padrão {1}", "第 {0} 圈 · 节奏型 {1}", "Круг {0} · паттерн {1}"],
  /* Pistas y edición */
  ["Pistas (un anillo cada una)", "Tracks (one ring each)", "Pistas (um anel cada)", "音轨(每轨一个圆环)", "Дорожки (по кольцу на каждую)"],
  ["Clave", "Clave", "Clave", "木棒", "Клаве"],
  ["Conga", "Conga", "Conga", "康加鼓", "Конга"],
  ["Campana", "Cowbell", "Sino", "牛铃", "Ковбелл"],
  ["Hi-hat abierto", "Open hi-hat", "Hi-hat aberto", "开镲", "Открытый хай-хэт"],
  ["Hi-hat cerrado", "Closed hi-hat", "Hi-hat fechado", "闭镲", "Закрытый хай-хэт"],
  ["Clap", "Clap", "Clap", "拍手", "Клэп"],
  ["Caja", "Snare", "Caixa", "军鼓", "Малый барабан"],
  ["Bombo", "Kick", "Bumbo", "底鼓", "Бочка"],
  ["MUDO", "MUTE", "MUDO", "静音", "ВЫКЛ"],
  ["SON", "ON", "SOM", "发声", "ВКЛ"],
  ["Silenciar {0}", "Mute {0}", "Silenciar {0}", "静音 {0}", "Заглушить: {0}"],
  ["ROT", "ROT", "ROT", "旋转", "СДВ"],
  ["Pista seleccionada", "Selected track", "Pista selecionada", "所选音轨", "Выбранная дорожка"],
  ["Editar · {0}", "Edit · {0}", "Editar · {0}", "编辑 · {0}", "Правка · {0}"],
  ["Pasos", "Steps", "Passos", "步数", "Шаги"],
  ["Pulsos", "Pulses", "Pulsos", "脉冲数", "Импульсы"],
  ["Rotación", "Rotation", "Rotação", "旋转", "Сдвиг"],
  ["Nota MIDI", "MIDI note", "Nota MIDI", "MIDI 音符", "MIDI-нота"],
  ["Aleatorio", "Random", "Aleatório", "随机", "Случайно"],
  ["Limpiar", "Clear", "Limpar", "清除", "Очистить"],
  ["Probar nota MIDI", "Test MIDI note", "Testar nota MIDI", "测试 MIDI 音符", "Проверить MIDI-ноту"],
  ["Mover Pulsos reparte los golpes de forma euclidiana sobre los pasos. Tocar un punto del anillo lo activa o lo apaga a mano.",
   "Moving Pulses spreads the hits evenly (Euclidean) across the steps. Tapping a dot on the ring turns it on or off by hand.",
   "Mover Pulsos distribui as batidas de forma euclidiana pelos passos. Tocar num ponto do anel liga ou desliga manualmente.",
   "调节“脉冲数”会按欧几里得方式把击点均匀分布到各步上。点击圆环上的圆点可手动开启或关闭。",
   "Изменение «Импульсов» равномерно (по Евклиду) распределяет удары по шагам. Нажатие на точку кольца включает или выключает её вручную."],
  ["Elige un puerto de salida MIDI para probar la nota.", "Choose a MIDI output port to test the note.", "Escolha uma porta de saída MIDI para testar a nota.", "请选择 MIDI 输出端口来测试音符。", "Выберите выходной MIDI-порт, чтобы проверить ноту."],
  ["No se pudo enviar al puerto elegido.", "Could not send to the selected port.", "Não foi possível enviar para a porta escolhida.", "无法发送到所选端口。", "Не удалось отправить на выбранный порт."],
  /* Sonido */
  ["Sonido de la pista", "Track sound", "Som da pista", "音轨音色", "Звук дорожки"],
  ["Sonido · {0}", "Sound · {0}", "Som · {0}", "音色 · {0}", "Звук · {0}"],
  ["Fuente", "Source", "Fonte", "音源", "Источник"],
  ["Muestra cargada", "Loaded sample", "Amostra carregada", "已载入采样", "Загруженный сэмпл"],
  ["Muestra", "Sample", "Amostra", "采样", "Сэмпл"],
  ["Cargar muestra…", "Load sample…", "Carregar amostra…", "载入采样…", "Загрузить сэмпл…"],
  ["Sin muestra", "No sample", "Sem amostra", "无采样", "Нет сэмпла"],
  ["Sin muestra (usar kit)", "No sample (use kit)", "Sem amostra (usar kit)", "无采样(使用鼓组)", "Без сэмпла (набор)"],
  ["Sin muestras cargadas", "No samples loaded", "Nenhuma amostra carregada", "尚未载入采样", "Сэмплы не загружены"],
  ["Paneo", "Pan", "Pan", "声像", "Панорама"],
  ["Afinación", "Pitch", "Afinação", "音高", "Высота"],
  ["Decay", "Decay", "Decay", "衰减", "Спад"],
  ["Reversa (solo muestras)", "Reverse (samples only)", "Reverso (só amostras)", "反向(仅采样)", "Реверс (только сэмплы)"],
  ["Probar sonido", "Test sound", "Testar som", "试听", "Прослушать"],
  ["También puedes arrastrar un archivo de audio sobre un anillo del círculo para asignarlo a esa pista. Afinación en semitonos; Decay en porcentaje (menos de 100 corta la muestra).",
   "You can also drag an audio file onto a ring of the circle to assign it to that track. Pitch is in semitones; Decay is a percentage (below 100 cuts the sample short).",
   "Você também pode arrastar um arquivo de áudio sobre um anel do círculo para atribuí-lo a essa pista. Afinação em semitons; Decay em porcentagem (abaixo de 100 corta a amostra).",
   "也可以把音频文件拖到圆环的某一个圈上,分配给对应音轨。音高以半音为单位;衰减为百分比(低于 100 会截短采样)。",
   "Можно также перетащить аудиофайл на одно из колец круга, чтобы назначить его этой дорожке. Высота — в полутонах; «Спад» — в процентах (меньше 100 обрезает сэмпл)."],
  /* Packs */
  ["Packs de samples", "Sample packs", "Packs de amostras", "采样包", "Сэмпл-паки"],
  ["Cargar pack (carpeta)…", "Load pack (folder)…", "Carregar pack (pasta)…", "载入采样包(文件夹)…", "Загрузить пак (папка)…"],
  ["Cargar archivos…", "Load files…", "Carregar arquivos…", "载入文件…", "Загрузить файлы…"],
  ["Sin packs cargados.", "No packs loaded.", "Nenhum pack carregado.", "尚未载入采样包。", "Паки не загружены."],
  ["Elige una carpeta con tus muestras (wav, mp3, ogg, flac o aiff) o arrástrala sobre el círculo. Cada archivo se asigna a la pista que su nombre sugiere (kick, snare, clap, hat, open hat, conga, cowbell, clave) y puedes corregirlo con el selector Muestra de cada pista. Aplicar cambia todo el kit a ese pack. Los packs quedan guardados en este navegador.",
   "Choose a folder with your samples (wav, mp3, ogg, flac or aiff) or drag it onto the circle. Each file is assigned to the track its name suggests (kick, snare, clap, hat, open hat, conga, cowbell, clave), and you can fix it with each track's Sample selector. Apply switches the whole kit to that pack. Packs stay saved in this browser.",
   "Escolha uma pasta com suas amostras (wav, mp3, ogg, flac ou aiff) ou arraste-a sobre o círculo. Cada arquivo é atribuído à pista que o nome sugere (kick, snare, clap, hat, open hat, conga, cowbell, clave) e você pode corrigir com o seletor Amostra de cada pista. Aplicar troca todo o kit para esse pack. Os packs ficam salvos neste navegador.",
   "选择包含采样的文件夹(wav、mp3、ogg、flac 或 aiff),或把它拖到圆环上。每个文件会按文件名分配到对应音轨(kick、snare、clap、hat、open hat、conga、cowbell、clave),你也可以用每条音轨的“采样”选择器手动更正。“应用”会把整套鼓组切换为该采样包。采样包会保存在此浏览器中。",
   "Выберите папку с сэмплами (wav, mp3, ogg, flac или aiff) или перетащите её на круг. Каждый файл назначается дорожке, на которую указывает его имя (kick, snare, clap, hat, open hat, conga, cowbell, clave); исправить можно селектором «Сэмпл» у каждой дорожки. «Применить» переключает весь набор на этот пак. Паки сохраняются в этом браузере."],
  ["Aplicar", "Apply", "Aplicar", "应用", "Применить"],
  ["Quitar pack", "Remove pack", "Remover pack", "移除采样包", "Удалить пак"],
  ["Pack · {0}", "Pack · {0}", "Pack · {0}", "采样包 · {0}", "Пак · {0}"],
  ["Sueltas", "Loose files", "Avulsas", "单个文件", "Отдельные"],
  ["Pack «{0}»: no reconocí nombres de instrumentos (kick, snare, hat, clap…). Asigna a mano con el selector Muestra de cada pista.",
   "Pack «{0}»: no instrument names recognised (kick, snare, hat, clap…). Assign by hand with each track's Sample selector.",
   "Pack «{0}»: não reconheci nomes de instrumentos (kick, snare, hat, clap…). Atribua manualmente com o seletor Amostra de cada pista.",
   "采样包“{0}”:未识别出乐器名称(kick、snare、hat、clap…)。请用每条音轨的“采样”选择器手动分配。",
   "Пак «{0}»: не распознал названия инструментов (kick, snare, hat, clap…). Назначьте вручную селектором «Сэмпл» у каждой дорожки."],
  ["Decodificando pack «{0}»…", "Decoding pack «{0}»…", "Decodificando pack «{0}»…", "正在解码采样包“{0}”…", "Декодирую пак «{0}»…"],
  ["Pack «{0}»: {1} pista(s) asignada(s).", "Pack «{0}»: {1} track(s) assigned.", "Pack «{0}»: {1} pista(s) atribuída(s).", "采样包“{0}”:已分配 {1} 条音轨。", "Пак «{0}»: назначено дорожек: {1}."],
  ["Pack «{0}»: {1} pista(s) asignada(s). Sin muestra: {2}.", "Pack «{0}»: {1} track(s) assigned. No sample for: {2}.", "Pack «{0}»: {1} pista(s) atribuída(s). Sem amostra: {2}.", "采样包“{0}”:已分配 {1} 条音轨。无采样:{2}。", "Пак «{0}»: назначено дорожек: {1}. Без сэмпла: {2}."],
  ["No se pudo decodificar alguna muestra del pack «{0}».", "Could not decode a sample of pack «{0}».", "Não foi possível decodificar alguma amostra do pack «{0}».", "无法解码采样包“{0}”中的某个采样。", "Не удалось декодировать один из сэмплов пака «{0}»."],
  ["Pack «{0}» quitado.", "Pack «{0}» removed.", "Pack «{0}» removido.", "已移除采样包“{0}”。", "Пак «{0}» удалён."],
  ["No encontré archivos de audio (wav, mp3, ogg, flac, aiff).", "No audio files found (wav, mp3, ogg, flac, aiff).", "Não encontrei arquivos de áudio (wav, mp3, ogg, flac, aiff).", "未找到音频文件(wav、mp3、ogg、flac、aiff)。", "Аудиофайлы не найдены (wav, mp3, ogg, flac, aiff)."],
  ["Cargados {0} archivo(s) en: {1}.", "Loaded {0} file(s) in: {1}.", "{0} arquivo(s) carregado(s) em: {1}.", "已载入 {0} 个文件,位于:{1}。", "Загружено файлов: {0}, в: {1}."],
  ["Formato no reconocido: {0}", "Unrecognised format: {0}", "Formato não reconhecido: {0}", "无法识别的格式:{0}", "Неизвестный формат: {0}"],
  ["Cargando {0}…", "Loading {0}…", "Carregando {0}…", "正在载入 {0}…", "Загрузка {0}…"],
  ["No se pudo leer {0}", "Could not read {0}", "Não foi possível ler {0}", "无法读取 {0}", "Не удалось прочитать {0}"],
  ["No se pudo decodificar {0}", "Could not decode {0}", "Não foi possível decodificar {0}", "无法解码 {0}", "Не удалось декодировать {0}"],
  ["{0} muestra(s) recuperadas de este navegador.", "{0} sample(s) restored from this browser.", "{0} amostra(s) recuperada(s) deste navegador.", "已从此浏览器恢复 {0} 个采样。", "Восстановлено из браузера сэмплов: {0}."],
  /* Presets */
  ["Presets", "Presets", "Presets", "预设", "Пресеты"],
  ["Nombre", "Name", "Nome", "名称", "Название"],
  ["Mi preset", "My preset", "Meu preset", "我的预设", "Мой пресет"],
  ["Guardar", "Save", "Salvar", "保存", "Сохранить"],
  ["Exportar archivo", "Export file", "Exportar arquivo", "导出文件", "Экспорт в файл"],
  ["Importar archivo…", "Import file…", "Importar arquivo…", "导入文件…", "Импорт из файла…"],
  ["Guardados", "Saved", "Salvos", "已保存", "Сохранённые"],
  ["Cargar", "Load", "Carregar", "载入", "Загрузить"],
  ["Borrar", "Delete", "Apagar", "删除", "Удалить"],
  ["Un preset guarda patrones A–H, arreglo, tempo y el sonido de cada pista. Las muestras se vuelven a enlazar por nombre desde el pack cargado.",
   "A preset stores patterns A–H, arrangement, tempo and each track's sound. Samples are re-linked by name from the loaded pack.",
   "Um preset guarda padrões A–H, arranjo, andamento e o som de cada pista. As amostras são religadas pelo nome a partir do pack carregado.",
   "预设会保存节奏型 A–H、编排、速度以及每条音轨的音色。采样会根据文件名从已载入的采样包中重新关联。",
   "Пресет сохраняет паттерны A–H, аранжировку, темп и звук каждой дорожки. Сэмплы заново привязываются по имени из загруженного пака."],
  ["Archivo de preset no válido para esta versión.", "Preset file not valid for this version.", "Arquivo de preset inválido para esta versão.", "此预设文件不适用于当前版本。", "Файл пресета недействителен для этой версии."],
  ["Preset «{0}» cargado.", "Preset «{0}» loaded.", "Preset «{0}» carregado.", "已载入预设“{0}”。", "Пресет «{0}» загружен."],
  [" Faltan muestras (carga su pack): {0}", " Missing samples (load their pack): {0}", " Faltam amostras (carregue o pack): {0}", " 缺少采样(请载入对应采样包):{0}", " Не хватает сэмплов (загрузите их пак): {0}"],
  ["sin nombre", "unnamed", "sem nome", "未命名", "без названия"],
  ["Preset cargado, pero alguna muestra no se pudo decodificar.", "Preset loaded, but a sample could not be decoded.", "Preset carregado, mas alguma amostra não pôde ser decodificada.", "预设已载入,但有采样无法解码。", "Пресет загружен, но один из сэмплов не удалось декодировать."],
  ["Elige un preset…", "Choose a preset…", "Escolha um preset…", "选择预设…", "Выберите пресет…"],
  ["Sin presets guardados", "No saved presets", "Nenhum preset salvo", "没有已保存的预设", "Нет сохранённых пресетов"],
  ["Enviado: {0} · Recibido: {1}", "Sent: {0} · Received: {1}", "Enviado: {0} · Recebido: {1}", "已发送:{0} · 已接收:{1}", "Отправлено: {0} · Получено: {1}"],
  ["Preset {0}", "Preset {0}", "Preset {0}", "预设 {0}", "Пресет {0}"],
  ["Preset «{0}» guardado en este navegador.", "Preset «{0}» saved in this browser.", "Preset «{0}» salvo neste navegador.", "预设“{0}”已保存到此浏览器。", "Пресет «{0}» сохранён в этом браузере."],
  ["El navegador no permite guardar aquí: el preset vive solo en esta sesión. Usa Exportar archivo.", "The browser does not allow saving here: the preset lives only in this session. Use Export file.", "O navegador não permite salvar aqui: o preset vive só nesta sessão. Use Exportar arquivo.", "浏览器不允许在此保存:预设仅存在于本次会话。请使用“导出文件”。", "Браузер не разрешает сохранение здесь: пресет живёт только в этом сеансе. Используйте «Экспорт в файл»."],
  ["Preset «{0}» borrado.", "Preset «{0}» deleted.", "Preset «{0}» apagado.", "已删除预设“{0}”。", "Пресет «{0}» удалён."],
  ["Archivo de preset exportado.", "Preset file exported.", "Arquivo de preset exportado.", "预设文件已导出。", "Файл пресета экспортирован."],
  ["No se pudo guardar el archivo. Si abriste la página dentro de un visor, ábrela como archivo local en Chrome o Edge.", "Could not save the file. If you opened the page inside a viewer, open it as a local file in Chrome or Edge.", "Não foi possível salvar o arquivo. Se você abriu a página dentro de um visualizador, abra-a como arquivo local no Chrome ou Edge.", "无法保存文件。如果你是在查看器中打开此页面,请改用 Chrome 或 Edge 以本地文件方式打开。", "Не удалось сохранить файл. Если страница открыта во встроенном просмотрщике, откройте её как локальный файл в Chrome или Edge."],
  ["El archivo no es un JSON válido.", "The file is not valid JSON.", "O arquivo não é um JSON válido.", "该文件不是有效的 JSON。", "Файл не является корректным JSON."],
  /* Exportar */
  ["Exportar", "Export", "Exportar", "导出", "Экспорт"],
  ["Vueltas", "Cycles", "Voltas", "圈数", "Круги"],
  ["auto", "auto", "auto", "自动", "авто"],
  ["Exportar MIDI (.mid)", "Export MIDI (.mid)", "Exportar MIDI (.mid)", "导出 MIDI (.mid)", "Экспорт MIDI (.mid)"],
  ["Exportar audio (.wav)", "Export audio (.wav)", "Exportar áudio (.wav)", "导出音频 (.wav)", "Экспорт аудио (.wav)"],
  ["Exporta lo que suena: en modo arreglo, la canción completa; en bucle, el patrón actual. «auto» = arreglo completo, o 4 vueltas en bucle. El MIDI usa el canal y las notas de la sección MIDI; el audio usa tus muestras y mezcla.",
   "Exports what plays: in arrangement mode, the whole song; in loop mode, the current pattern. «auto» = full arrangement, or 4 cycles in loop mode. The MIDI uses the channel and notes from the MIDI section; the audio uses your samples and mix.",
   "Exporta o que toca: no modo arranjo, a música completa; no loop, o padrão atual. «auto» = arranjo completo, ou 4 voltas no loop. O MIDI usa o canal e as notas da seção MIDI; o áudio usa suas amostras e mixagem.",
   "导出正在播放的内容:编排模式下导出整首曲子;循环模式下导出当前节奏型。“自动”= 完整编排,循环模式下为 4 圈。MIDI 使用 MIDI 区域中的通道和音符;音频使用你的采样和混音设置。",
   "Экспортируется то, что звучит: в режиме аранжировки — вся композиция, в режиме цикла — текущий паттерн. «авто» = вся аранжировка или 4 круга в цикле. MIDI использует канал и ноты из раздела MIDI; аудио — ваши сэмплы и микс."],
  ["Este navegador no tiene OfflineAudioContext.", "This browser has no OfflineAudioContext.", "Este navegador não tem OfflineAudioContext.", "此浏览器不支持 OfflineAudioContext。", "В этом браузере нет OfflineAudioContext."],
  ["MIDI exportado: {0} vueltas, {1} bytes.", "MIDI exported: {0} cycles, {1} bytes.", "MIDI exportado: {0} voltas, {1} bytes.", "MIDI 已导出:{0} 圈,{1} 字节。", "MIDI экспортирован: кругов {0}, байт {1}."],
  ["Exportación cancelada o bloqueada por el navegador. Abre el archivo .html en Chrome o Edge.", "Export cancelled or blocked by the browser. Open the .html file in Chrome or Edge.", "Exportação cancelada ou bloqueada pelo navegador. Abra o arquivo .html no Chrome ou Edge.", "导出已取消或被浏览器阻止。请在 Chrome 或 Edge 中打开 .html 文件。", "Экспорт отменён или заблокирован браузером. Откройте файл .html в Chrome или Edge."],
  ["Renderizando audio…", "Rendering audio…", "Renderizando áudio…", "正在渲染音频…", "Рендеринг аудио…"],
  ["WAV exportado: {0} vueltas, {1} s.", "WAV exported: {0} cycles, {1} s.", "WAV exportado: {0} voltas, {1} s.", "WAV 已导出:{0} 圈,{1} 秒。", "WAV экспортирован: кругов {0}, {1} с."],
  ["No se pudo renderizar: {0}", "Could not render: {0}", "Não foi possível renderizar: {0}", "无法渲染:{0}", "Не удалось выполнить рендер: {0}"],
  /* MIDI */
  ["MIDI", "MIDI", "MIDI", "MIDI", "MIDI"],
  ["Conectar MIDI", "Connect MIDI", "Conectar MIDI", "连接 MIDI", "Подключить MIDI"],
  ["MIDI sin conectar.", "MIDI not connected.", "MIDI não conectado.", "MIDI 未连接。", "MIDI не подключён."],
  ["Salida", "Output", "Saída", "输出", "Выход"],
  ["Sin puertos", "No ports", "Sem portas", "无端口", "Нет портов"],
  ["Ninguno", "None", "Nenhum", "无", "Нет"],
  ["Canal", "Channel", "Canal", "通道", "Канал"],
  ["Velocidad", "Velocity", "Velocidade", "力度", "Velocity"],
  ["Enviar reloj, Start y Stop", "Send clock, Start and Stop", "Enviar clock, Start e Stop", "发送时钟、Start 和 Stop", "Отправлять clock, Start и Stop"],
  ["Sonar con el audio interno", "Play with internal audio", "Soar com o áudio interno", "同时使用内部音频发声", "Играть внутренним звуком"],
  ["Sincronía", "Sync", "Sincronia", "同步", "Синхронизация"],
  ["Interna (maestro)", "Internal (master)", "Interna (mestre)", "内部(主控)", "Внутренняя (ведущий)"],
  ["Externa (sigue el reloj)", "External (follows the clock)", "Externa (segue o clock)", "外部(跟随时钟)", "Внешняя (по тактам)"],
  ["Entrada", "Input", "Entrada", "输入", "Вход"],
  ["Notas por defecto: mapa de batería General MIDI (bombo 36, caja 38, clap 39, hi-hat 42 y 46, campana 56, conga 63, clave 75), canal 10. Para Ableton Live: en Windows crea un puerto con loopMIDI; en macOS activa el bus IAC. Luego, en Preferencias → Link, Tempo & MIDI, activa Track en ese puerto (y Sync si usas el reloj).",
   "Default notes: General MIDI drum map (kick 36, snare 38, clap 39, hi-hat 42 and 46, cowbell 56, conga 63, clave 75), channel 10. For Ableton Live: on Windows create a port with loopMIDI; on macOS enable the IAC bus. Then, in Preferences → Link, Tempo & MIDI, turn on Track for that port (and Sync if you use the clock).",
   "Notas padrão: mapa de bateria General MIDI (bumbo 36, caixa 38, clap 39, hi-hat 42 e 46, sino 56, conga 63, clave 75), canal 10. Para Ableton Live: no Windows crie uma porta com loopMIDI; no macOS ative o barramento IAC. Depois, em Preferências → Link, Tempo & MIDI, ative Track nessa porta (e Sync se usar o clock).",
   "默认音符:General MIDI 鼓映射(底鼓 36、军鼓 38、拍手 39、踩镲 42 和 46、牛铃 56、康加鼓 63、木棒 75),通道 10。Ableton Live 使用方法:Windows 下用 loopMIDI 创建一个端口;macOS 下启用 IAC 总线。然后在“偏好设置 → Link, Tempo & MIDI”中为该端口开启 Track(如需使用时钟,再开启 Sync)。",
   "Ноты по умолчанию: ударная карта General MIDI (бочка 36, малый 38, клэп 39, хай-хэт 42 и 46, ковбелл 56, конга 63, клаве 75), канал 10. Для Ableton Live: в Windows создайте порт через loopMIDI; в macOS включите шину IAC. Затем в Preferences → Link, Tempo & MIDI включите Track для этого порта (и Sync, если используете clock)."],
  ["MIDI conectado: {0} salida(s), {1} entrada(s).", "MIDI connected: {0} output(s), {1} input(s).", "MIDI conectado: {0} saída(s), {1} entrada(s).", "MIDI 已连接:{0} 个输出,{1} 个输入。", "MIDI подключён: выходов {0}, входов {1}."],
  ["Este navegador o marco no ofrece Web MIDI. Abre la página en Chrome o Edge de escritorio, fuera del visor.", "This browser or frame does not offer Web MIDI. Open the page in desktop Chrome or Edge, outside the viewer.", "Este navegador ou frame não oferece Web MIDI. Abra a página no Chrome ou Edge de desktop, fora do visualizador.", "此浏览器或框架不支持 Web MIDI。请在桌面版 Chrome 或 Edge 中、于查看器之外打开此页面。", "Этот браузер или фрейм не поддерживает Web MIDI. Откройте страницу в настольном Chrome или Edge, вне просмотрщика."],
  ["Solicitando acceso MIDI…", "Requesting MIDI access…", "Solicitando acesso MIDI…", "正在请求 MIDI 访问权限…", "Запрашиваю доступ к MIDI…"],
  ["Acceso MIDI bloqueado ({0}). El visor puede impedirlo: abre la página en Chrome o Edge de escritorio y acepta el permiso.", "MIDI access blocked ({0}). The viewer may prevent it: open the page in desktop Chrome or Edge and accept the permission.", "Acesso MIDI bloqueado ({0}). O visualizador pode impedir: abra a página no Chrome ou Edge de desktop e aceite a permissão.", "MIDI 访问被阻止({0})。查看器可能会禁止:请在桌面版 Chrome 或 Edge 中打开页面并允许权限。", "Доступ к MIDI заблокирован ({0}). Возможно, его запрещает просмотрщик: откройте страницу в настольном Chrome или Edge и разрешите доступ."],
  ["Elige una entrada MIDI que envíe el reloj (por ejemplo, el puerto virtual que usa Ableton).", "Choose a MIDI input that sends the clock (for example, the virtual port Ableton uses).", "Escolha uma entrada MIDI que envie o clock (por exemplo, a porta virtual que o Ableton usa).", "请选择发送时钟的 MIDI 输入(例如 Ableton 使用的虚拟端口)。", "Выберите MIDI-вход, который шлёт clock (например, виртуальный порт Ableton)."],
  /* Paneles */
  ["Desplegar panel", "Expand panel", "Expandir painel", "展开面板", "Развернуть панель"],
  ["Plegar panel", "Collapse panel", "Recolher painel", "折叠面板", "Свернуть панель"],
  ["Arrastrar panel", "Drag panel", "Arrastar painel", "拖动面板", "Перетащить панель"],
  ["Subir panel", "Move panel up", "Subir painel", "上移面板", "Поднять панель"],
  ["Bajar panel", "Move panel down", "Descer painel", "下移面板", "Опустить панель"],
  ["Arreglo (encadenar patrones)", "Arrangement (chain patterns)", "Arranjo (encadear padrões)", "编排(串联节奏型)", "Аранжировка (цепочка паттернов)"],
  ["Bucle: repite el patrón elegido", "Loop: repeats the chosen pattern", "Loop: repete o padrão escolhido", "循环:重复所选节奏型", "Цикл: повторяет выбранный паттерн"],
  ["Canción: toca la lista en orden", "Song: plays the list in order", "Música: toca a lista em ordem", "歌曲:按顺序播放列表", "Песня: играет список по порядку"],
  ["Patrón", "Pattern", "Padrão", "节奏型", "Паттерн"],
  ["+ Sección", "+ Section", "+ Seção", "+ 段落", "+ Секция"],
  ["Añadir bloque:", "Add block:", "Adicionar bloco:", "添加段落：", "Добавить блок:"],
  ["Duplicar", "Duplicate", "Duplicar", "复制", "Дублировать"],
  ["Mover a la izquierda", "Move left", "Mover para a esquerda", "向左移", "Влево"],
  ["Mover a la derecha", "Move right", "Mover para a direita", "向右移", "Вправо"],
  ["Quitar bloque", "Remove block", "Remover bloco", "删除段落", "Удалить блок"],
  ["Empezar sesión de cero", "Start a fresh session", "Começar sessão do zero", "重新开始会话", "Начать сессию с нуля"],
  ["La sesión se guarda sola en este navegador (patrones, arreglo, sonido de cada pista, mezcla y MIDI) y vuelve al abrir la página.", "The session saves itself in this browser (patterns, arrangement, each track's sound, mix and MIDI) and comes back when you open the page.", "A sessão é salva sozinha neste navegador (padrões, arranjo, som de cada pista, mistura e MIDI) e volta ao abrir a página.", "会话会自动保存在此浏览器中（节奏型、编排、各轨音色、混音和 MIDI），重新打开页面时恢复。", "Сессия сохраняется автоматически в этом браузере (паттерны, аранжировка, звук каждой дорожки, микс и MIDI) и возвращается при открытии страницы."],
  ["Cada letra (A–H) es un patrón: un círculo completo con todas sus pistas. Cada bloque es un patrón y su ancho muestra cuántas vueltas dura; los bloques suenan de izquierda a derecha y, al terminar el último, vuelve el primero. Toca una letra para añadir un bloque, toca un bloque para editarlo y arrástralo para cambiar el orden. En modo Bucle suena solo el patrón elegido.", "Each letter (A–H) is a pattern: one full circle with all its tracks. Each block is a pattern and its width shows how many cycles it lasts; blocks play left to right and, after the last one, the first returns. Tap a letter to add a block, tap a block to edit it and drag it to change the order. In Loop mode only the chosen pattern plays.", "Cada letra (A–H) é um padrão: um círculo completo com todas as pistas. Cada bloco é um padrão e sua largura mostra quantas voltas dura; os blocos tocam da esquerda para a direita e, ao terminar o último, volta o primeiro. Toque numa letra para adicionar um bloco, toque num bloco para editá-lo e arraste para mudar a ordem. No modo Loop toca só o padrão escolhido.", "每个字母（A–H）是一个节奏型：包含所有音轨的一整圈。每个段落就是一个节奏型，宽度表示持续的圈数；段落从左到右播放，最后一个结束后回到第一个。点字母添加段落，点段落进行编辑，拖动可改变顺序。循环模式只播放所选节奏型。", "Каждая буква (A–H) — это паттерн: полный круг со всеми дорожками. Каждый блок — паттерн, его ширина показывает число кругов; блоки играют слева направо, после последнего снова идёт первый. Нажмите букву, чтобы добавить блок, нажмите блок для правки и перетащите, чтобы изменить порядок. В режиме цикла играет только выбранный паттерн."],
  ["Sesión anterior recuperada.", "Previous session restored.", "Sessão anterior recuperada.", "已恢复上次会话。", "Предыдущая сессия восстановлена."],
  ["Mundo y euclidianos", "World and Euclidean", "Mundo e euclidianos", "世界与欧几里得节奏", "Мир и евклидовы"],
  ["Hip hop y bass", "Hip hop and bass", "Hip hop e bass", "嘻哈与低音", "Хип-хоп и бас"],
  ["Reggae y caribe", "Reggae and Caribbean", "Reggae e Caribe", "雷鬼与加勒比", "Регги и Карибы"],
  ["Pop y rock", "Pop and rock", "Pop e rock", "流行与摇滚", "Поп и рок"],
  ["Tresillo (8)", "Tresillo (8)", "Tresillo (8)", "Tresillo（8）", "Трезильо (8)"],
  ["Habanera (8)", "Habanera (8)", "Habanera (8)", "Habanera（8）", "Хабанера (8)"],
  ["Cinquillo (8)", "Cinquillo (8)", "Cinquillo (8)", "Cinquillo（8）", "Синкильо (8)"],
  ["Shiko (16)", "Shiko (16)", "Shiko (16)", "Shiko（16）", "Шико (16)"],
  ["Aksak 9/8 (2+2+2+3)", "Aksak 9/8 (2+2+2+3)", "Aksak 9/8 (2+2+2+3)", "Aksak 9/8（2+2+2+3）", "Аксак 9/8 (2+2+2+3)"],
  ["Búlgaro 7/8 (2+2+3)", "Bulgarian 7/8 (2+2+3)", "Búlgaro 7/8 (2+2+3)", "保加利亚 7/8（2+2+3）", "Болгарский 7/8 (2+2+3)"],
  ["Euclidiano 5 en 13", "Euclidean 5 in 13", "Euclidiano 5 em 13", "欧几里得 13 取 5", "Евклидов 5 из 13"],
  ["Salsa", "Salsa", "Salsa", "萨尔萨", "Сальса"],
  ["Cumbia", "Cumbia", "Cúmbia", "昆比亚", "Кумбия"],
  ["Merengue", "Merengue", "Merengue", "梅伦格", "Меренге"],
  ["Reguetón (dembow)", "Reggaeton (dembow)", "Reggaeton (dembow)", "雷鬼顿（dembow）", "Реггетон (dembow)"],
  ["Samba", "Samba", "Samba", "桑巴", "Самба"],
  ["Afrobeat", "Afrobeat", "Afrobeat", "非洲节拍", "Афробит"],
  ["Hip hop boom bap", "Hip hop boom bap", "Hip hop boom bap", "嘻哈 boom bap", "Хип-хоп бум-бэп"],
  ["Trap", "Trap", "Trap", "Trap", "Трэп"],
  ["UK garage 2-step", "UK garage 2-step", "UK garage 2-step", "英式 garage 2-step", "UK garage 2-step"],
  ["Drum and bass", "Drum and bass", "Drum and bass", "鼓打贝斯", "Драм-н-бейс"],
  ["Dubstep (half-time)", "Dubstep (half-time)", "Dubstep (half-time)", "Dubstep（半速）", "Дабстеп (half-time)"],
  ["Reggae one drop", "Reggae one drop", "Reggae one drop", "雷鬼 one drop", "Регги one drop"],
  ["Reggae steppers", "Reggae steppers", "Reggae steppers", "雷鬼 steppers", "Регги steppers"],
  ["Ska", "Ska", "Ska", "斯卡", "Ска"],
  ["Rock", "Rock", "Rock", "摇滚", "Рок"],
  ["Punk", "Punk", "Punk", "朋克", "Панк"],
  ["Post-punk", "Post-punk", "Pós-punk", "后朋克", "Пост-панк"],
  ["Disco", "Disco", "Disco", "迪斯科", "Диско"],
  ["Funk", "Funk", "Funk", "放克", "Фанк"],
  ["Electro", "Electro", "Electro", "Electro", "Электро"],
  ["Electroclash", "Electroclash", "Electroclash", "Electroclash", "Электроклэш"],
  ["Audio", "Audio", "Áudio", "音频", "Аудио"],
  ["Salida general", "Main output", "Saída geral", "总输出", "Общий выход"],
  ["Predeterminada del sistema", "System default", "Padrão do sistema", "系统默认", "По умолчанию"],
  ["Buscar salidas de audio", "Find audio outputs", "Buscar saídas de áudio", "查找音频输出", "Найти аудиовыходы"],
  ["Cada pista a su propia salida", "Each track to its own output", "Cada pista para sua própria saída", "每个音轨单独输出", "Каждая дорожка на свой выход"],
  ["Guardar captura (PNG)", "Save snapshot (PNG)", "Salvar captura (PNG)", "保存截图 (PNG)", "Сохранить снимок (PNG)"],
  ["Abrir captura…", "Open snapshot…", "Abrir captura…", "打开截图…", "Открыть снимок…"],
  ["Para sacar el audio hacia otro programa, elige un cable virtual (por ejemplo VB-Cable) como salida. Una salida es un par estéreo: para pistas separadas hace falta un cable virtual por cada una.", "To send the audio to another program, choose a virtual cable (for example VB-Cable) as the output. One output is one stereo pair: separate tracks need one virtual cable each.", "Para enviar o áudio a outro programa, escolha um cabo virtual (por exemplo VB-Cable) como saída. Uma saída é um par estéreo: para pistas separadas é preciso um cabo virtual para cada uma.", "要把音频送到其他程序，请选择虚拟线缆（例如 VB-Cable）作为输出。一个输出是一对立体声：分轨需要每轨一条虚拟线缆。", "Чтобы вывести звук в другую программу, выберите виртуальный кабель (например, VB-Cable) как выход. Один выход — стереопара: для раздельных дорожек нужен свой виртуальный кабель для каждой."],
  ["Este navegador no permite elegir la salida. Usa Chrome o Edge reciente.", "This browser cannot choose the output. Use a recent Chrome or Edge.", "Este navegador não permite escolher a saída. Use Chrome ou Edge recente.", "此浏览器无法选择输出。请使用较新的 Chrome 或 Edge。", "Этот браузер не позволяет выбрать выход. Используйте свежий Chrome или Edge."],
  ["Salida general: {0}", "Main output: {0}", "Saída geral: {0}", "总输出：{0}", "Общий выход: {0}"],
  ["Salida general: predeterminada.", "Main output: system default.", "Saída geral: padrão do sistema.", "总输出：系统默认。", "Общий выход: по умолчанию."],
  ["No se pudo usar esa salida ({0}).", "That output could not be used ({0}).", "Não foi possível usar essa saída ({0}).", "无法使用该输出（{0}）。", "Не удалось использовать этот выход ({0})."],
  ["{0} salida(s) encontradas.", "{0} output(s) found.", "{0} saída(s) encontradas.", "找到 {0} 个输出。", "Найдено выходов: {0}."],
  ["No se pudo crear la captura.", "The snapshot could not be created.", "Não foi possível criar a captura.", "无法创建截图。", "Не удалось создать снимок."],
  ["Captura guardada. Contiene la sesión completa: puedes abrirla con «Importar archivo…».", "Snapshot saved. It holds the full session: open it with “Import file…”.", "Captura salva. Contém a sessão completa: abra com «Importar arquivo…».", "截图已保存。其中包含完整会话：可用“导入文件…”打开。", "Снимок сохранён. В нём вся сессия: откройте через «Импорт файла…»."],
  ["Esta imagen no trae datos de Clave Circular.", "This image has no Clave Circular data.", "Esta imagem não traz dados do Clave Circular.", "此图片不含 Clave Circular 数据。", "В этом изображении нет данных Clave Circular."],
  ["Bajo", "Bass", "Baixo", "贝斯", "Бас"],
  ["Activar bajo", "Enable bass", "Ativar baixo", "启用贝斯", "Включить бас"],
  ["Tónica", "Root note", "Tônica", "主音", "Тоника"],
  ["Octava", "Octave", "Oitava", "八度", "Октава"],
  ["1 (grave)", "1 (low)", "1 (grave)", "1（低）", "1 (низкая)"],
  ["Progresión", "Progression", "Progressão", "和弦进行", "Прогрессия"],
  ["Vueltas por acorde", "Cycles per chord", "Voltas por acorde", "每个和弦的圈数", "Кругов на аккорд"],
  ["Patrón del bajo", "Bass pattern", "Padrão do baixo", "贝斯节奏型", "Паттерн баса"],
  ["Pasos", "Steps", "Passos", "步数", "Шаги"],
  ["Acento", "Accent", "Acento", "重音", "Акцент"],
  ["Sube una octava", "Up an octave", "Sobe uma oitava", "升高八度", "На октаву вверх"],
  ["Toca la quinta", "Plays the fifth", "Toca a quinta", "弹五度", "Играет квинту"],
  ["Onda", "Waveform", "Onda", "波形", "Форма волны"],
  ["Sierra", "Saw", "Serra", "锯齿波", "Пила"],
  ["Cuadrada", "Square", "Quadrada", "方波", "Меандр"],
  ["Sierra + sub", "Saw + sub", "Serra + sub", "锯齿波 + 低八度", "Пила + саб"],
  ["Filtro", "Filter", "Filtro", "滤波", "Фильтр"],
  ["Resonancia", "Resonance", "Ressonância", "共振", "Резонанс"],
  ["Envolvente", "Envelope", "Envelope", "包络", "Огибающая"],
  ["Caída", "Decay", "Queda", "衰减", "Спад"],
  ["Deslizamiento", "Glide", "Deslize", "滑音", "Глайд"],
  ["Volumen del bajo", "Bass volume", "Volume do baixo", "贝斯音量", "Громкость баса"],
  ["Canal MIDI del bajo", "Bass MIDI channel", "Canal MIDI do baixo", "贝斯 MIDI 通道", "MIDI-канал баса"],
  ["El bajo usa el mismo reloj que las pistas. La progresión avanza una vez por vuelta (o cada 2 o 4 vueltas) y cada nota toma la fundamental del acorde, o la quinta u octava en los pasos acentuados. Toca un paso: apagado, encendido, acento.", "The bass uses the same clock as the tracks. The progression advances once per cycle (or every 2 or 4 cycles) and each note takes the chord root, or the fifth or octave on accented steps. Tap a step: off, on, accent.", "O baixo usa o mesmo relógio das pistas. A progressão avança uma vez por volta (ou a cada 2 ou 4 voltas) e cada nota toma a fundamental do acorde, ou a quinta ou oitava nos passos acentuados. Toque um passo: desligado, ligado, acento.", "贝斯与各音轨共用同一时钟。和弦进行每圈前进一次（或每 2、4 圈），每个音取和弦根音，重音步取五度或八度。点一个步：关、开、重音。", "Бас использует те же часы, что и дорожки. Прогрессия сдвигается раз за круг (или за 2 или 4 круга), каждая нота берёт основной тон аккорда, а на акцентах — квинту или октаву. Нажмите шаг: выкл, вкл, акцент."],
  ["Menor", "Minor", "Menor", "小调", "Минор"],
  ["Mayor", "Major", "Maior", "大调", "Мажор"],
  ["Dórico", "Dorian", "Dórico", "多利亚", "Дорийский"],
  ["Frigio", "Phrygian", "Frígio", "弗里几亚", "Фригийский"],
  ["Corcheas", "Eighths", "Colcheias", "八分音符", "Восьмые"],
  ["Contratiempos", "Off-beats", "Contratempos", "反拍", "Офф-бит"],
  ["Sincopado", "Syncopated", "Sincopado", "切分", "Синкопа"],
  ["Tresillo", "Tresillo", "Tresillo", "Tresillo", "Трезильо"],
  ["Motor en semicorcheas", "16th drive", "Motor em semicolcheias", "十六分驱动", "Шестнадцатые"],
  ["Seguir al bombo", "Follow the kick", "Seguir o bumbo", "跟随底鼓", "Как бочка"],
  ["Personalizado", "Custom", "Personalizado", "自定义", "Свой"],
  ["Raíz ahora: {0} · acorde {1} de {2}", "Root now: {0} · chord {1} of {2}", "Raiz agora: {0} · acorde {1} de {2}", "当前根音：{0} · 和弦 {1}/{2}", "Сейчас: {0} · аккорд {1} из {2}"],
  ["Do", "C", "Dó", "C", "До"],
  ["Do♯", "C♯", "Dó♯", "C♯", "До♯"],
  ["Re", "D", "Ré", "D", "Ре"],
  ["Re♯", "D♯", "Ré♯", "D♯", "Ре♯"],
  ["Mi", "E", "Mi", "E", "Ми"],
  ["Fa", "F", "Fá", "F", "Фа"],
  ["Fa♯", "F♯", "Fá♯", "F♯", "Фа♯"],
  ["Sol", "G", "Sol", "G", "Соль"],
  ["Sol♯", "G♯", "Sol♯", "G♯", "Соль♯"],
  ["La", "A", "Lá", "A", "Ля"],
  ["La♯", "A♯", "Lá♯", "A♯", "Ля♯"],
  ["Si", "B", "Si", "B", "Си"],
  ["Principal", "Main groove", "Principal", "主节奏", "Основной"],
  ["Variación", "Variation", "Variação", "变奏", "Вариация"],
  ["Breakdown", "Breakdown", "Breakdown", "分解段", "Брейкдаун"],
  ["Subida", "Build-up", "Subida", "推进段", "Нарастание"],
  ["Intro", "Intro", "Intro", "前奏", "Интро"],
  ["Fill corto", "Short fill", "Fill curto", "短过门", "Короткий филл"],
  ["Fill largo", "Long fill", "Fill longo", "长过门", "Длинный филл"],
  ["Final", "Ending", "Final", "结尾", "Финал"],
  ["Cargar también variaciones, fills e intro en A–H y el arreglo", "Also load variations, fills and intro into A–H and the arrangement", "Carregar também variações, fills e intro em A–H e o arranjo", "同时把变奏、过门和前奏载入 A–H 与编排", "Также загрузить вариации, филлы и интро в A–H и аранжировку"],
  ["Género cargado: A–H con variaciones y arreglo (Intro → Principal → Fill → Variación…). Pásalo a modo Canción para oírlo completo.", "Genre loaded: A–H with variations and arrangement (Intro → Main → Fill → Variation…). Switch to Song mode to hear it in full.", "Gênero carregado: A–H com variações e arranjo (Intro → Principal → Fill → Variação…). Mude para o modo Canção para ouvir completo.", "已载入该风格：A–H 含变奏与编排（前奏 → 主节奏 → 过门 → 变奏…）。切换到歌曲模式可完整试听。", "Жанр загружен: A–H с вариациями и аранжировкой (Интро → Основной → Филл → Вариация…). Переключитесь в режим песни, чтобы услышать целиком."],
  ["Percusión", "Percussion", "Percussão", "打击乐", "Перкуссия"],
  ["Teoría", "Theory", "Teoria", "乐理", "Теория"],
  ["Círculo", "Circle", "Círculo", "圆环", "Круг"],
  ["Cromático", "Chromatic", "Cromático", "半音阶", "Хроматический"],
  ["De quintas", "Circle of fifths", "De quintas", "五度圈", "Квинтовый"],
  ["Bajo: cada anillo es un grado de la escala (fuera la octava, dentro la raíz del acorde). Toca un punto para poner la nota de ese paso; otra vez para acento; otra vez para quitarla.", "Bass: each ring is a scale degree (outside the octave, inside the chord root). Tap a dot to place that step's note; again for accent; again to remove it.", "Baixo: cada anel é um grau da escala (fora a oitava, dentro a raiz do acorde). Toque num ponto para pôr a nota desse passo; de novo para acento; de novo para remover.", "贝斯：每个圆环是一个音阶级数（外圈为八度，内圈为和弦根音）。点一个点放置该步的音；再点为重音；再点则删除。", "Бас: каждое кольцо — ступень гаммы (снаружи октава, внутри основной тон аккорда). Нажмите точку, чтобы поставить ноту шага; ещё раз — акцент; ещё раз — убрать."],
  ["Los puntos llenos son las notas de la escala; el anillo marca la tónica; el triángulo es el acorde que suena; las flechas siguen la progresión.", "Filled dots are the scale notes; the ring marks the tonic; the triangle is the chord that is playing; arrows follow the progression.", "Os pontos cheios são as notas da escala; o anel marca a tônica; o triângulo é o acorde que toca; as setas seguem a progressão.", "实心点是音阶内的音；圆环标出主音；三角形是当前和弦；箭头沿和弦进行。", "Заполненные точки — ноты гаммы; кольцо — тоника; треугольник — звучащий аккорд; стрелки идут по прогрессии."],
  ["Vaciar lista", "Clear list", "Limpar lista", "清空列表", "Очистить список"],
  ["Patrón de la sección", "Section pattern", "Padrão da seção", "段落的节奏型", "Паттерн секции"],
  ["Quitar sección", "Remove section", "Remover seção", "删除段落", "Удалить секцию"],
  ["La lista está vacía. Añade una sección con + Sección.", "The list is empty. Add a section with + Section.", "A lista está vazia. Adicione uma seção com + Seção.", "列表为空。点击“+ 段落”添加。", "Список пуст. Добавьте секцию кнопкой + Секция."],
  ["Resumen: {0} · {1} vueltas · {2} s", "Summary: {0} · {1} cycles · {2} s", "Resumo: {0} · {1} voltas · {2} s", "概要:{0} · {1} 圈 · {2} 秒", "Итого: {0} · кругов {1} · {2} с"],
  ["Ahora estás en modo Bucle: la lista no suena. Cambia a Canción para usarla.", "You are in Loop mode: the list is not played. Switch to Song to use it.", "Você está no modo Loop: a lista não toca. Mude para Música para usá-la.", "当前为循环模式:列表不会播放。切换到“歌曲”模式即可使用。", "Сейчас режим «Цикл»: список не играет. Переключитесь на «Песня», чтобы его использовать."],
  ["Cada letra (A–H) es un patrón: un círculo completo con todas sus pistas. En modo Bucle suena solo el patrón elegido. En modo Canción suena la lista de arriba hacia abajo: cada fila toca su patrón durante las vueltas que indiques y, al terminar la última, la lista vuelve a empezar. Ejemplo: A ×2, B ×1, A ×2 = A dos vueltas, B una vuelta, A dos vueltas, y repite.",
   "Each letter (A–H) is a pattern: a full circle with all its tracks. In Loop mode only the chosen pattern plays. In Song mode the list plays from top to bottom: each row plays its pattern for the number of cycles you set and, after the last one, the list starts over. Example: A ×2, B ×1, A ×2 = A for two cycles, B for one cycle, A for two cycles, and repeat.",
   "Cada letra (A–H) é um padrão: um círculo completo com todas as suas pistas. No modo Loop toca só o padrão escolhido. No modo Música a lista toca de cima para baixo: cada linha toca seu padrão pelas voltas que você indicar e, ao terminar a última, a lista recomeça. Exemplo: A ×2, B ×1, A ×2 = A duas voltas, B uma volta, A duas voltas, e repete.",
   "每个字母(A–H)是一个节奏型:包含全部音轨的完整圆环。循环模式只播放所选的节奏型。歌曲模式会从上到下播放列表:每一行按你设定的圈数播放其节奏型,最后一行结束后列表从头再来。例如:A ×2、B ×1、A ×2 = A 播放两圈、B 一圈、A 两圈,然后重复。",
   "Каждая буква (A–H) — это паттерн: целый круг со всеми дорожками. В режиме «Цикл» играет только выбранный паттерн. В режиме «Песня» список играет сверху вниз: каждая строка играет свой паттерн указанное число кругов, а после последней список начинается заново. Пример: A ×2, B ×1, A ×2 = A два круга, B один круг, A два круга и по новой."],
  ["Patrón actual:", "Current pattern:", "Padrão atual:", "当前节奏型:", "Текущий паттерн:"],
  ["Patrones: toca una letra para verla y editarla", "Patterns: tap a letter to view and edit it", "Padrões: toque numa letra para vê-la e editá-la", "节奏型:点击字母即可查看和编辑", "Паттерны: нажмите на букву, чтобы увидеть и изменить"],
  ["Automático (según la pantalla)", "Automatic (by screen size)", "Automático (conforme a tela)", "自动(按屏幕大小)", "Авто (по размеру экрана)"],
  ["En L · paneles bajo el círculo", "L-shape · panels below the circle", "Em L · painéis sob o círculo", "L 形 · 面板置于圆环下方", "Г-образно · панели под кругом"],
  ["Mover al otro lado", "Move to the other side", "Mover para o outro lado", "移到另一侧", "Переместить на другую сторону"],
  /* Kits y tensión */
  ["EBM potente", "Powerful EBM", "EBM potente", "强力 EBM", "Мощный EBM"],
  ["IDM glitch", "Glitch IDM", "IDM glitch", "故障 IDM", "Глитч-IDM"],
  ["Drill & bass", "Drill & bass", "Drill & bass", "Drill & bass", "Drill & bass"],
  ["Tensión", "Tension", "Tensão", "张力", "Напряжение"],
  ["Disminuido", "Diminished", "Diminuto", "减和弦", "Уменьшённый"],
  ["Disminuido 7ª", "Diminished 7th", "Diminuto 7ª", "减七和弦", "Уменьшённый септаккорд"],
  ["Tritono (díada)", "Tritone (dyad)", "Trítono (díade)", "三全音(二度叠置)", "Тритон (диада)"],
  ["Tritono tenso", "Tense tritone", "Trítono tenso", "Tritono tenso", "Tritono tenso"],
  ["Semitono nervioso", "Nervous semitone", "Semitom nervoso", "Semitono nervioso", "Semitono nervioso"],
  ["Tritono pulsante", "Pulsing tritone", "Trítono pulsante", "Tritono pulsante", "Tritono pulsante"],
  ["Sub con tritono", "Sub with tritone", "Sub com trítono", "Sub con tritono", "Sub con tritono"],
  /* Afinación */
  ["Lissajous (afinación)", "Lissajous (tuning)", "Lissajous (afinação)", "利萨如(调音)", "Лиссажу (строй)"],
  ["Temperamento", "Temperament", "Temperamento", "律制", "Строй"],
  ["Igual (12 por octava)", "Equal (12 per octave)", "Igual (12 por oitava)", "平均律(每八度12个)", "Равномерный (12 на октаву)"],
  ["Justo (5 límites)", "Just (5-limit)", "Justo (5 limites)", "纯律(5限)", "Чистый (5-лимитный)"],
  ["Igual", "Equal", "Igual", "平均律", "Равномерный"],
  ["Justo", "Just", "Justo", "纯律", "Чистый"],
  ["Raíz–3ª", "Root–3rd", "Raiz–3ª", "根音–三度", "Основа–терция"],
  ["Raíz–5ª", "Root–5th", "Raiz–5ª", "根音–五度", "Основа–квинта"],
  ["3ª–5ª", "3rd–5th", "3ª–5ª", "三度–五度", "Терция–квинта"],
  ["El temperamento afina el sonido interno del bajo y del arpegio: igual (12 notas iguales por octava) o justo (razones puras respecto a la tónica del bajo). La salida MIDI no cambia: las notas se envían iguales.", "Temperament tunes the internal sound of the bass and arpeggiator: equal (12 equal notes per octave) or just (pure ratios relative to the bass root). MIDI output does not change: notes are sent as equal.", "O temperamento afina o som interno do baixo e do arpejador: igual (12 notas iguais por oitava) ou justo (razões puras em relação à tônica do baixo). A saída MIDI não muda: as notas são enviadas iguais.", "律制调整贝斯和琶音器的内部声音:平均律(每八度12个等分音)或纯律(相对贝斯主音的纯比例)。MIDI 输出不变,音符按平均律发送。", "Строй настраивает внутренний звук баса и арпеджиатора: равномерный (12 равных нот на октаву) или чистый (чистые соотношения от тоники баса). MIDI-выход не меняется: ноты отправляются равномерными."],
  ["Lissajous: dos tonos con razón entera trazan una figura cerrada y quieta. Si la afinación se aparta de esa razón, la figura gira; cuanto más rápido gira, más desafinado está el intervalo (la velocidad está ampliada para verla). En igual, las terceras y quintas giran un poco; en justo quedan quietas dentro de la tonalidad, y los acordes de otros grados sí giran. Las cifras son los centésimos de desviación respecto a la razón pura.", "Lissajous: two tones in an integer ratio draw a closed, still figure. If the tuning departs from that ratio the figure rotates; the faster it turns, the more out of tune the interval is (speed is magnified so you can see it). In equal temperament, thirds and fifths turn slightly; in just they stay still within the key, while chords on other degrees do turn. The numbers are the deviation in cents from the pure ratio.", "Lissajous: dois tons em razão inteira traçam uma figura fechada e parada. Se a afinação se afasta dessa razão, a figura gira; quanto mais rápido gira, mais desafinado o intervalo (a velocidade é ampliada para ser vista). Em igual, terças e quintas giram um pouco; em justo ficam paradas dentro da tonalidade, e os acordes de outros graus giram. Os números são os centésimos de desvio da razão pura.", "利萨如:整数比的两个音画出封闭且静止的图形。若调音偏离该比例,图形会旋转;转得越快,音程越不准(速度已放大以便观察)。平均律中三度和五度会略微旋转;纯律在调内保持静止,其他级数的和弦则会旋转。数字为相对纯比例的音分偏差。", "Лиссажу: два тона с целым соотношением рисуют замкнутую неподвижную фигуру. Если строй отклоняется от него, фигура вращается; чем быстрее, тем фальшивее интервал (скорость увеличена для наглядности). В равномерном строе терции и квинты слегка вращаются; в чистом внутри тональности стоят на месте, а аккорды других ступеней вращаются. Числа — отклонение в центах от чистого соотношения."],
  /* Tonnetz */
  ["Tonnetz (espejo)", "Tonnetz (mirror)", "Tonnetz (espelho)", "Tonnetz(镜像)", "Тоннетц (зеркало)"],
  ["Espejo (relativo)", "Mirror (relative)", "Espelho (relativo)", "镜像(关系调)", "Зеркало (параллельный)"],
  ["eje del tritono", "tritone axis", "eixo do trítono", "三全音轴", "ось тритона"],
  ["Acorde disminuido: sin espejo", "Diminished chord: no mirror", "Acorde diminuto: sem espelho", "减和弦:无镜像", "Уменьшённый аккорд: без зеркала"],
  ["Tonnetz: cada punto es una nota; subir a la derecha es una quinta, hacia arriba a la derecha una tercera mayor y hacia arriba a la izquierda una tercera menor. Cada triángulo es un acorde (apuntando arriba, mayor; abajo, menor). El espejo (R) es el triángulo vecino que comparte una arista: el acorde relativo. Esa reflexión cae sobre un eje de tritono. P es el paralelo y L el acorde líder.", "Tonnetz: each dot is a note; moving right is a fifth, up-right a major third and up-left a minor third. Each triangle is a chord (pointing up, major; down, minor). The mirror (R) is the neighbouring triangle sharing an edge: the relative chord. That reflection falls on a tritone axis. P is the parallel and L the leading-tone chord.", "Tonnetz: cada ponto é uma nota; para a direita é uma quinta, para cima à direita uma terça maior e para cima à esquerda uma terça menor. Cada triângulo é um acorde (para cima, maior; para baixo, menor). O espelho (R) é o triângulo vizinho que compartilha uma aresta: o acorde relativo. Essa reflexão cai sobre um eixo de trítono. P é o paralelo e L o acorde líder.", "Tonnetz:每个点是一个音;向右为五度,右上为大三度,左上为小三度。每个三角形是一个和弦(尖朝上为大,朝下为小)。镜像(R)是共享一条边的相邻三角形,即关系和弦,该反射落在三全音轴上。P 为平行和弦,L 为导音和弦。", "Тоннетц: каждая точка — нота; вправо — квинта, вверх-вправо — большая терция, вверх-влево — малая терция. Каждый треугольник — аккорд (вершиной вверх — мажор, вниз — минор). Зеркало (R) — соседний треугольник с общей стороной: параллельный аккорд; отражение проходит по оси тритона. P — одноимённый, L — аккорд ведущего тона."],
  /* Arpegiador */
  ["Arpegiador", "Arpeggiator", "Arpejador", "琶音器", "Арпеджиатор"],
  ["Activar arpegiador", "Enable arpeggiator", "Ativar arpejador", "启用琶音器", "Включить арпеджиатор"],
  ["Preset de arpegio", "Arpeggio preset", "Preset de arpejo", "琶音预设", "Пресет арпеджио"],
  ["Modo", "Mode", "Modo", "模式", "Режим"],
  ["Subida", "Up", "Subida", "上行", "Вверх"],
  ["Bajada", "Down", "Descida", "下行", "Вниз"],
  ["Sube y baja", "Up and down", "Sobe e desce", "上下行", "Вверх и вниз"],
  ["Alterno", "Alternating", "Alternado", "交替", "Чередование"],
  ["Aleatorio", "Random", "Aleatório", "随机", "Случайно"],
  ["Acorde", "Chord", "Acorde", "和弦", "Аккорд"],
  ["Tríada", "Triad", "Tríade", "三和弦", "Трезвучие"],
  ["Séptima", "Seventh", "Sétima", "七和弦", "Септаккорд"],
  ["Quinta (power)", "Fifth (power)", "Quinta (power)", "五度(强力)", "Квинта (пауэр)"],
  ["Suspendido", "Suspended", "Suspenso", "挂留", "Субквартовый"],
  ["Novena añadida", "Added ninth", "Nona adicionada", "加九", "С добавленной нонoй"],
  ["Notas por vuelta", "Notes per cycle", "Notas por volta", "每圈音符数", "Нот за круг"],
  ["Corcheas (8)", "Eighths (8)", "Colcheias (8)", "八分音符 (8)", "Восьмые (8)"],
  ["Tresillos (12)", "Triplets (12)", "Tercinas (12)", "三连音 (12)", "Триоли (12)"],
  ["Semicorcheas (16)", "Sixteenths (16)", "Semicolcheias (16)", "十六分音符 (16)", "Шестнадцатые (16)"],
  ["Tresillos rápidos (24)", "Fast triplets (24)", "Tercinas rápidas (24)", "快三连音 (24)", "Быстрые триоли (24)"],
  ["Fusas (32)", "Thirty-seconds (32)", "Fusas (32)", "三十二分音符 (32)", "Тридцать вторые (32)"],
  ["Octavas", "Octaves", "Oitavas", "八度数", "Октавы"],
  ["Octava base", "Base octave", "Oitava base", "起始八度", "Базовая октава"],
  ["2 (grave)", "2 (low)", "2 (grave)", "2 (低)", "2 (низкая)"],
  ["5 (aguda)", "5 (high)", "5 (aguda)", "5 (高)", "5 (высокая)"],
  ["Ritmo", "Rhythm", "Ritmo", "节奏", "Ритм"],
  ["Todos los pasos", "Every step", "Todos os passos", "每一步", "Каждый шаг"],
  ["Contratiempos", "Offbeats", "Contratempos", "反拍", "Offbeat"],
  ["Galope", "Gallop", "Galope", "疾驰", "Галоп"],
  ["Duración de nota", "Note length", "Duração da nota", "音符时值", "Длина ноты"],
  ["Triangular", "Triangle", "Triangular", "三角波", "Треугольная"],
  ["Volumen del arpegio", "Arpeggio volume", "Volume do arpejo", "琶音音量", "Громкость арпеджио"],
  ["Canal MIDI del arpegio", "Arpeggio MIDI channel", "Canal MIDI do arpejo", "琶音 MIDI 通道", "MIDI-канал арпеджио"],
  ["El arpegiador usa el mismo reloj y la misma progresión del bajo (tónica y acordes de la pestaña Bajo). Recorre las notas del acorde que suena en cada vuelta. Va por su propio canal MIDI.", "The arpeggiator uses the same clock and the bass progression (root and chords from the Bass tab). It walks through the notes of the chord sounding on each cycle, on its own MIDI channel.", "O arpejador usa o mesmo relógio e a progressão do baixo (tônica e acordes da aba Baixo). Percorre as notas do acorde de cada volta, em seu próprio canal MIDI.", "琶音器使用相同的时钟和贝斯的和弦进行(贝斯页的主音与和弦),在每一圈循环当前和弦的音符,使用独立的 MIDI 通道。", "Арпеджиатор использует те же часы и прогрессию баса (тоника и аккорды вкладки Бас), проходит ноты звучащего аккорда на каждом круге и работает на своём MIDI-канале."],
  ["Clásico ascendente", "Classic ascending", "Clássico ascendente", "Clásico ascendente", "Clásico ascendente"],
  ["Trance en subida", "Rising trance", "Trance em subida", "Trance en subida", "Trance en subida"],
  ["Latino sincopado", "Syncopated Latin", "Latino sincopado", "Latino sincopado", "Latino sincopado"],
  ["Descendente suave", "Soft descending", "Descendente suave", "Descendente suave", "Descendente suave"],
  ["Aleatorio brillante", "Bright random", "Aleatório brilhante", "Aleatorio brillante", "Aleatorio brillante"],
  ["Tresillos", "Triplets", "Tercinas", "Tresillos", "Tresillos"],
  ["Quintas rodantes", "Rolling fifths", "Quintas rolantes", "Quintas rodantes", "Quintas rodantes"],
  /* Escenas: categorías y nombres */
  ["Latinos y afro", "Latin and Afro", "Latinos e afro", "拉丁与非洲", "Латино и афро"],
  ["Trance y progresivo", "Trance and progressive", "Trance e progressivo", "Trance 与 Progressive", "Транс и прогрессив"],
  ["Drum & bass y jungle", "Drum & bass and jungle", "Drum & bass e jungle", "Drum & bass 与 Jungle", "Драм-н-бейс и джангл"],
  ["Hip hop y trap", "Hip hop and trap", "Hip hop e trap", "嘻哈与 Trap", "Хип-хоп и трэп"],
  ["Dub y bass", "Dub and bass", "Dub e bass", "Dub 与 Bass", "Даб и басс"],
  ["Urbano latino", "Latin urban", "Urbano latino", "拉丁都市", "Латинский урбан"],
  ["Electro y synth", "Electro and synth", "Electro e synth", "Electro 与合成器", "Электро и синти"],
  ["Euclidiano y poliritmo", "Euclidean and polyrhythm", "Euclidiano e poliritmo", "欧几里得与复节奏", "Евклидовы ритмы и полиритмия"],
  ["Clave de rumba", "Rumba clave", "Clave de rumba", "伦巴 Clave", "Клаве румбы"],
  ["Clave de son", "Son clave", "Clave de son", "颂 Clave", "Клаве сон"],
  ["House clásico", "Classic house", "House clássico", "经典 House", "Классический хаус"],
  ["Poliritmo euclidiano", "Euclidean polyrhythm", "Poliritmo euclidiano", "欧几里得复节奏", "Евклидова полиритмия"]
  ].forEach(R);

  var LANG = "es";
  try {
    var sl = localStorage.getItem("cc.lang");
    if (sl && LANGS.indexOf(sl) >= 0) LANG = sl;
    else {
      var nl = ((navigator.language || "es") + "").toLowerCase().slice(0, 2);
      if (LANGS.indexOf(nl) >= 0) LANG = nl;
    }
  } catch (e) { /* sin almacenamiento */ }
  /* generativo: generativo, modulación, MIDI por pista */
  [
  ["Generativo", "Generative", "Generativo", "生成", "Генератив"],
  ["Pista seleccionada", "Selected track", "Pista selecionada", "所选轨道", "Выбранная дорожка"],
  ["Probabilidad", "Probability", "Probabilidade", "概率", "Вероятность"],
  ["Intensidad de mutación", "Mutation strength", "Intensidade da mutação", "变异强度", "Сила мутации"],
  ["Proteger el primer paso", "Protect the first step", "Proteger o primeiro passo", "保护第一步", "Защитить первый шаг"],
  ["Mutar pista", "Mutate track", "Mutar pista", "变异当前轨道", "Мутировать дорожку"],
  ["Mutar todas", "Mutate all", "Mutar todas", "全部变异", "Мутировать все"],
  ["Adoptar la variación actual", "Keep current variation", "Adotar a variação atual", "采用当前变化", "Принять текущую вариацию"],
  ["Evolucionar mientras suena (el patrón dibujado es el ADN y no se pierde)", "Evolve while playing (the drawn pattern is the DNA and is never lost)", "Evoluir enquanto toca (o padrão desenhado é o DNA e não se perde)", "播放时演化(所绘节奏型即 DNA,不会丢失)", "Эволюция во время игры (нарисованный паттерн — это ДНК, он не теряется)"],
  ["Cada (vueltas)", "Every (cycles)", "A cada (voltas)", "每隔(圈数)", "Каждые (круги)"],
  ["Aplicar a", "Apply to", "Aplicar a", "应用于", "Применить к"],
  ["Todas las pistas", "All tracks", "Todas as pistas", "所有轨道", "Все дорожки"],
  ["Polimetría: longitudes distintas", "Polymeter: different lengths", "Polimetria: comprimentos diferentes", "复合节拍:各轨长度不同", "Полиметрия: разная длина"],
  ["Bajo y armonía", "Bass and harmony", "Baixo e harmonia", "贝斯与和声", "Бас и гармония"],
  ["Caminata aleatoria del bajo", "Bass random walk", "Caminhada aleatória do baixo", "贝斯随机游走", "Случайное блуждание баса"],
  ["Acordes", "Chords", "Acordes", "和弦数", "Аккорды"],
  ["Progresión por Tonnetz", "Tonnetz progression", "Progressão por Tonnetz", "Tonnetz 和弦进行", "Прогрессия по Tonnetz"],
  ["Tonnetz", "Tonnetz", "Tonnetz", "Tonnetz", "Тоннетц"],
  ["La probabilidad hace que cada golpe de la pista suene o no al azar. Mutar mueve golpes a pasos vecinos sin cambiar cuántos son. Evolucionar aplica esa mutación cada cierto número de vueltas sobre una copia: el patrón dibujado queda intacto y la variación se descarta al volver a tocar. La caminata recorre los grados del bajo con pasos pequeños. La progresión por Tonnetz encadena acordes de la escala que comparten dos notas y cierra volviendo al primero. La exportación a MIDI y WAV usa el patrón dibujado, sin probabilidad ni evolución.",
   "Probability makes each hit of the track sound or not at random. Mutate moves hits to neighbouring steps without changing how many there are. Evolve applies that mutation every set number of cycles on a copy: the drawn pattern stays intact and the variation is discarded when you play again. The walk moves through the bass degrees in small steps. The Tonnetz progression chains chords of the scale that share two notes and closes by returning to the first. MIDI and WAV export use the drawn pattern, without probability or evolution.",
   "A probabilidade faz cada golpe da pista soar ou não ao acaso. Mutar move golpes para passos vizinhos sem mudar quantos são. Evoluir aplica essa mutação a cada certo número de voltas sobre uma cópia: o padrão desenhado fica intacto e a variação é descartada ao tocar de novo. A caminhada percorre os graus do baixo com passos pequenos. A progressão por Tonnetz encadeia acordes da escala que compartilham duas notas e fecha voltando ao primeiro. A exportação MIDI e WAV usa o padrão desenhado, sem probabilidade nem evolução.",
   "概率决定轨道的每一击随机发声与否。变异把击点移到相邻步,击点总数不变。演化每隔若干圈在副本上应用变异:所绘节奏型保持不变,再次播放时丢弃变化。游走以小步在贝斯音级间移动。Tonnetz 进行把音阶内共享两个音的和弦串联起来,并回到第一个和弦收尾。MIDI 与 WAV 导出使用所绘节奏型,不含概率和演化。",
   "Вероятность делает так, что каждый удар дорожки звучит или нет случайно. Мутация переносит удары на соседние шаги, не меняя их число. Эволюция применяет мутацию каждые несколько кругов к копии: нарисованный паттерн остаётся нетронутым, а вариация сбрасывается при новом запуске. Блуждание перемещается по ступеням баса малыми шагами. Прогрессия по Tonnetz соединяет аккорды лада с двумя общими нотами и замыкается возвратом к первому. Экспорт в MIDI и WAV использует нарисованный паттерн без вероятности и эволюции."],
  ["Modulación (CC por MIDI)", "Modulation (MIDI CC)", "Modulação (CC por MIDI)", "调制(MIDI CC)", "Модуляция (MIDI CC)"],
  ["Canal", "Channel", "Canal", "通道", "Канал"],
  ["Controlador (CC)", "Controller (CC)", "Controlador (CC)", "控制器(CC)", "Контроллер (CC)"],
  ["Forma", "Shape", "Forma", "波形", "Форма"],
  ["Periodo", "Period", "Período", "周期", "Период"],
  ["Mínimo", "Minimum", "Mínimo", "最小值", "Минимум"],
  ["Máximo", "Maximum", "Máximo", "最大值", "Максимум"],
  ["Seno", "Sine", "Seno", "正弦", "Синус"],
  ["Triángulo", "Triangle", "Triângulo", "三角", "Треугольник"],
  ["Sierra", "Saw", "Serra", "锯齿", "Пила"],
  ["Sierra inversa", "Reverse saw", "Serra inversa", "反向锯齿", "Обратная пила"],
  ["Cuadrada", "Square", "Quadrada", "方波", "Меандр"],
  ["Aleatoria escalonada", "Stepped random", "Aleatória escalonada", "阶梯随机", "Ступенчатый случайный"],
  ["¼ de vuelta", "¼ cycle", "¼ de volta", "¼ 圈", "¼ круга"],
  ["½ vuelta", "½ cycle", "½ volta", "½ 圈", "½ круга"],
  ["1 vuelta", "1 cycle", "1 volta", "1 圈", "1 круг"],
  ["2 vueltas", "2 cycles", "2 voltas", "2 圈", "2 круга"],
  ["4 vueltas", "4 cycles", "4 voltas", "4 圈", "4 круга"],
  ["8 vueltas", "8 cycles", "8 voltas", "8 圈", "8 кругов"],
  ["16 vueltas", "16 cycles", "16 voltas", "16 圈", "16 кругов"],
  ["Cada LFO envía un controlador (CC) al canal indicado, sincronizado con la vuelta. No cambia el sonido interno. Qué controladores responden depende del aparato: confírmalo en su manual.",
   "Each LFO sends a controller (CC) to the chosen channel, locked to the cycle. It does not change the internal sound. Which controllers respond depends on the device: check its manual.",
   "Cada LFO envia um controlador (CC) ao canal indicado, sincronizado com a volta. Não muda o som interno. Quais controladores respondem depende do aparelho: confirme no manual.",
   "每个 LFO 向指定通道发送一个控制器(CC),并与圈同步。不会改变内部声音。设备响应哪些控制器取决于设备本身,请查阅其说明书。",
   "Каждый LFO отправляет контроллер (CC) на выбранный канал, синхронно с кругом. Внутренний звук не меняется. Какие контроллеры отзываются, зависит от устройства: проверьте его руководство."],
  ["Canal MIDI de la pista", "Track MIDI channel", "Canal MIDI da pista", "轨道 MIDI 通道", "MIDI-канал дорожки"],
  ["Heredar (canal general)", "Inherit (general channel)", "Herdar (canal geral)", "继承(通用通道)", "Наследовать (общий канал)"],
  ["Perfil FM-1", "FM-1 profile", "Perfil FM-1", "FM-1 配置", "Профиль FM-1"],
  ["Perfil FM-1 (propuesta): busca la salida «FM-1», asigna los canales 1 a 8 a las ocho pistas, el 9 al bajo y el 10 al arpegio, y activa el reloj. Configura esos mismos canales de entrada en el FM-1.",
   "FM-1 profile (proposal): looks for the «FM-1» output, assigns channels 1 to 8 to the eight tracks, 9 to the bass and 10 to the arpeggio, and turns the clock on. Set the same input channels on the FM-1.",
   "Perfil FM-1 (proposta): procura a saída «FM-1», atribui os canais 1 a 8 às oito pistas, o 9 ao baixo e o 10 ao arpejo, e ativa o clock. Configure esses mesmos canais de entrada no FM-1.",
   "FM-1 配置(建议):查找“FM-1”输出端口,把通道 1 至 8 分配给八条轨道,9 给贝斯,10 给琶音,并开启时钟。请在 FM-1 上设置相同的输入通道。",
   "Профиль FM-1 (предложение): ищет выход «FM-1», назначает каналы 1–8 восьми дорожкам, 9 — басу и 10 — арпеджио и включает такт. Задайте те же входные каналы на FM-1."],
  ["Pista mutada: {0} pulsos conservados.", "Track mutated: {0} pulses kept.", "Pista mutada: {0} pulsos mantidos.", "轨道已变异:保留 {0} 个击点。", "Дорожка мутирована: сохранено ударов — {0}."],
  ["Todas las pistas mutadas.", "All tracks mutated.", "Todas as pistas mutadas.", "所有轨道已变异。", "Все дорожки мутированы."],
  ["Variación adoptada en {0} pista(s).", "Variation kept on {0} track(s).", "Variação adotada em {0} pista(s).", "已在 {0} 条轨道采用变化。", "Вариация принята на дорожках: {0}."],
  ["No hay variación que adoptar: activa Evolucionar y deja sonar unas vueltas.", "No variation to keep: turn on Evolve and let it play a few cycles.", "Não há variação para adotar: ative Evoluir e deixe tocar algumas voltas.", "没有可采用的变化:请开启演化并播放几圈。", "Нет вариации для принятия: включите эволюцию и дайте поиграть несколько кругов."],
  ["Longitudes distintas aplicadas.", "Different lengths applied.", "Comprimentos diferentes aplicados.", "已应用不同长度。", "Разная длина применена."],
  ["Caminata generada sobre {0} pasos.", "Walk generated over {0} steps.", "Caminhada gerada em {0} passos.", "已在 {0} 步上生成游走。", "Блуждание создано на {0} шагах."],
  ["Progresión Tonnetz: {0}", "Tonnetz progression: {0}", "Progressão Tonnetz: {0}", "Tonnetz 和弦进行:{0}", "Прогрессия Tonnetz: {0}"],
  ["Perfil FM-1 aplicado y salida «{0}» elegida.", "FM-1 profile applied and output «{0}» chosen.", "Perfil FM-1 aplicado e saída «{0}» escolhida.", "已应用 FM-1 配置并选择输出“{0}”。", "Профиль FM-1 применён, выбран выход «{0}»."],
  ["Perfil FM-1 aplicado. No encontré una salida llamada FM-1: conecta el MIDI y elígela en Salida.", "FM-1 profile applied. I found no output called FM-1: connect MIDI and pick it in Output.", "Perfil FM-1 aplicado. Não encontrei uma saída chamada FM-1: conecte o MIDI e escolha-a em Saída.", "已应用 FM-1 配置。未找到名为 FM-1 的输出:请连接 MIDI 并在“输出”中选择。", "Профиль FM-1 применён. Выход FM-1 не найден: подключите MIDI и выберите его в «Выход»."]
  ].forEach(R);

  /* perfil Electribe ESX-1 */
  [
  ["Perfil Electribe ESX-1", "Electribe ESX-1 profile", "Perfil Electribe ESX-1", "Electribe ESX-1 配置", "Профиль Electribe ESX-1"],
  ["Perfil Electribe ESX-1 (propuesta): busca una salida llamada «Electribe», «ESX» o «Korg», pone todas las pistas en el canal general 1 y asigna a cada una la nota de batería de fábrica del ESX-1 (pistas 1 a 8: C2, D2, E2, F2, G2, A2, C3, D3, es decir 36, 38, 40, 41, 43, 45, 48, 50). En el ESX-1 el reloj debe estar en «Ext».",
   "Electribe ESX-1 profile (proposal): looks for an output named «Electribe», «ESX» or «Korg», puts every track on global channel 1 and gives each the ESX-1 factory drum note (tracks 1 to 8: C2, D2, E2, F2, G2, A2, C3, D3, that is 36, 38, 40, 41, 43, 45, 48, 50). On the ESX-1 the clock must be set to «Ext».",
   "Perfil Electribe ESX-1 (proposta): procura uma saída chamada «Electribe», «ESX» ou «Korg», coloca todas as pistas no canal geral 1 e atribui a cada uma a nota de bateria de fábrica do ESX-1 (pistas 1 a 8: C2, D2, E2, F2, G2, A2, C3, D3, ou seja 36, 38, 40, 41, 43, 45, 48, 50). No ESX-1 o clock deve estar em «Ext».",
   "Electribe ESX-1 配置(建议):查找名为“Electribe”“ESX”或“Korg”的输出端口,把所有轨道设为全局通道 1,并为每条轨道指定 ESX-1 出厂鼓音符(轨道 1 至 8:C2、D2、E2、F2、G2、A2、C3、D3,即 36、38、40、41、43、45、48、50)。ESX-1 的时钟必须设为“Ext”。",
   "Профиль Electribe ESX-1 (предложение): ищет выход «Electribe», «ESX» или «Korg», ставит все дорожки на общий канал 1 и назначает каждой заводскую ноту ударных ESX-1 (дорожки 1–8: C2, D2, E2, F2, G2, A2, C3, D3, то есть 36, 38, 40, 41, 43, 45, 48, 50). В ESX-1 такт должен быть «Ext»."],
  ["Perfil Electribe ESX-1 aplicado y salida «{0}» elegida.", "Electribe ESX-1 profile applied and output «{0}» chosen.", "Perfil Electribe ESX-1 aplicado e saída «{0}» escolhida.", "已应用 Electribe ESX-1 配置并选择输出“{0}”。", "Профиль Electribe ESX-1 применён, выбран выход «{0}»."],
  ["Perfil Electribe ESX-1 aplicado. No encontré una salida con ese nombre: conecta el MIDI y elígela en Salida.", "Electribe ESX-1 profile applied. I found no output with that name: connect MIDI and pick it in Output.", "Perfil Electribe ESX-1 aplicado. Não encontrei uma saída com esse nome: conecte o MIDI e escolha-a em Saída.", "已应用 Electribe ESX-1 配置。未找到该名称的输出:请连接 MIDI 并在“输出”中选择。", "Профиль Electribe ESX-1 применён. Выход с таким именем не найден: подключите MIDI и выберите его в «Выход»."],
  ["Perfil Electribe Sampler", "Electribe Sampler profile", "Perfil Electribe Sampler", "Electribe Sampler 配置", "Профиль Electribe Sampler"],
  ["Perfil Electribe Sampler (propuesta): busca una salida llamada «Electribe», «ESX» o «Korg», asigna los canales 1 a 8 a las ocho pistas (según Korg, la parte n recibe por el canal n) y activa el reloj. En el equipo, el modo de reloj debe ser Ext.MIDI (cable MIDI), Ext.USB (cable USB) o Auto. Pone la nota de cada pista en 60 (C4), la nota por defecto del equipo.",
   "Electribe Sampler profile (proposal): looks for an output named «Electribe», «ESX» or «Korg», assigns channels 1 to 8 to the eight tracks (per Korg, part n receives on channel n) and turns the clock on. On the unit, the clock mode must be Ext.MIDI (MIDI cable), Ext.USB (USB cable) or Auto. It sets every track note to 60 (C4), the unit's default note.",
   "Perfil Electribe Sampler (proposta): procura uma saída chamada «Electribe», «ESX» ou «Korg», atribui os canais 1 a 8 às oito pistas (segundo a Korg, a parte n recebe pelo canal n) e ativa o clock. No equipamento, o modo de clock deve ser Ext.MIDI (cabo MIDI), Ext.USB (cabo USB) ou Auto. Define a nota de cada pista em 60 (C4), a nota padrão do equipamento.",
   "Electribe Sampler 配置(建议):查找名为“Electribe”“ESX”或“Korg”的输出端口,把通道 1 至 8 分配给八条轨道(据 Korg,第 n 个声部通过通道 n 接收)并开启时钟。设备上的时钟模式必须为 Ext.MIDI(MIDI 线)、Ext.USB(USB 线)或 Auto。每条轨道的音符设为 60(C4),即设备的默认音符。",
   "Профиль Electribe Sampler (предложение): ищет выход «Electribe», «ESX» или «Korg», назначает каналы 1–8 восьми дорожкам (по данным Korg, партия n принимает по каналу n) и включает такт. В устройстве режим такта должен быть Ext.MIDI (кабель MIDI), Ext.USB (кабель USB) или Auto. Нота каждой дорожки ставится 60 (C4) — нота устройства по умолчанию."],
  ["Perfil Electribe Sampler aplicado y salida «{0}» elegida.", "Electribe Sampler profile applied and output «{0}» chosen.", "Perfil Electribe Sampler aplicado e saída «{0}» escolhida.", "已应用 Electribe Sampler 配置并选择输出“{0}”。", "Профиль Electribe Sampler применён, выбран выход «{0}»."],
  ["Perfil Electribe Sampler aplicado. No encontré una salida con ese nombre: conecta el MIDI y elígela en Salida.", "Electribe Sampler profile applied. I found no output with that name: connect MIDI and pick it in Output.", "Perfil Electribe Sampler aplicado. Não encontrei uma saída com esse nome: conecte o MIDI e escolha-a em Saída.", "已应用 Electribe Sampler 配置。未找到该名称的输出:请连接 MIDI 并在“输出”中选择。", "Профиль Electribe Sampler применён. Выход с таким именем не найден: подключите MIDI и выберите его в «Выход»."]
  ].forEach(R);

  [["Ritmos del Perú", "Peruvian rhythms", "Ritmos do Peru", "秘鲁节奏", "Ритмы Перу"]].forEach(R);

  [["Peruano", "Peruvian", "Peruano", "秘鲁", "Перуанский"]].forEach(R);

  [
    ["Perfil Korg R3", "Korg R3 profile", "Perfil Korg R3", "Korg R3 配置", "Профиль Korg R3"],
    ["Perfil Korg R3 (propuesta): busca una salida llamada «R3» o «Korg», pone todas las pistas, el bajo y el arpegio en el canal 1 y activa el reloj. En la R3, pon Clock en «Ext MIDI» (o «Auto»), como indica su manual, y ajusta su canal MIDI a 1. El manual consultado no da el canal por defecto: compruébalo en el equipo.", "Korg R3 profile (proposal): looks for an output named “R3” or “Korg”, puts all tracks, the bass and the arpeggio on channel 1 and turns the clock on. On the R3, set Clock to “Ext MIDI” (or “Auto”), as its manual says, and set its MIDI channel to 1. The manual I read does not give the default channel: check it on the unit.", "Perfil Korg R3 (proposta): procura uma saída chamada «R3» ou «Korg», coloca todas as pistas, o baixo e o arpejo no canal 1 e liga o relógio. Na R3, ponha Clock em «Ext MIDI» (ou «Auto»), como diz o manual, e ajuste o canal MIDI para 1. O manual consultado não dá o canal padrão: confira no aparelho.", "Korg R3 配置（建议）：查找名为“R3”或“Korg”的输出，把所有音轨、贝斯和琶音放在通道 1，并开启时钟。在 R3 上按其手册把 Clock 设为“Ext MIDI”（或“Auto”），并把 MIDI 通道设为 1。所查手册未给出默认通道：请在设备上确认。", "Профиль Korg R3 (предложение): ищет выход «R3» или «Korg», ставит все дорожки, бас и арпеджио на канал 1 и включает тактовую синхронизацию. На R3 установите Clock в «Ext MIDI» (или «Auto»), как в её руководстве, и MIDI-канал 1. В изученном руководстве канал по умолчанию не указан: проверьте на устройстве."],
    ["Perfil Korg R3 aplicado y salida «{0}» elegida.", "Korg R3 profile applied and output “{0}” chosen.", "Perfil Korg R3 aplicado e saída «{0}» escolhida.", "已应用 Korg R3 配置并选择输出“{0}”。", "Профиль Korg R3 применён, выбран выход «{0}»."],
    ["Perfil Korg R3 aplicado. No encontré una salida con ese nombre: conecta el MIDI y elígela en Salida.", "Korg R3 profile applied. I found no output with that name: connect MIDI and choose it in Output.", "Perfil Korg R3 aplicado. Não encontrei uma saída com esse nome: conecte o MIDI e escolha-a em Saída.", "已应用 Korg R3 配置。未找到该名称的输出：请连接 MIDI 并在“输出”中选择。", "Профиль Korg R3 применён. Выход с таким именем не найден: подключите MIDI и выберите его в «Выход»."],
    ["Biblioteca de patterns", "Pattern library", "Biblioteca de patterns", "节奏型库", "Библиотека паттернов"],
    ["Guardar el patrón actual", "Save the current pattern", "Salvar o padrão atual", "保存当前节奏型", "Сохранить текущий паттерн"],
    ["Biblioteca", "Library", "Biblioteca", "库", "Библиотека"],
    ["Cargar en", "Load into", "Carregar em", "载入到", "Загрузить в"],
    ["Patrón actual", "Current pattern", "Padrão atual", "当前节奏型", "Текущий паттерн"],
    ["Aplicar también tempo y compases", "Also apply tempo and beats", "Aplicar também andamento e compassos", "同时应用速度和拍数", "Также применить темп и размер"],
    ["Exportar biblioteca", "Export library", "Exportar biblioteca", "导出库", "Экспорт библиотеки"],
    ["Importar…", "Import…", "Importar…", "导入…", "Импорт…"],
    ["Mi pattern", "My pattern", "Meu pattern", "我的节奏型", "Мой паттерн"],
    ["Guarda aquí patrones sueltos (las ocho pistas del patrón que estás editando) y cárgalos en cualquier letra A–H, de este o de otro preset. Se guardan en este navegador; exporta el archivo para llevarlos a otro equipo o compartirlos.", "Store single patterns here (the eight tracks of the pattern you are editing) and load them into any letter A–H, in this or another preset. They are kept in this browser; export the file to move them to another computer or share them.", "Guarde aqui padrões soltos (as oito pistas do padrão que você está editando) e carregue-os em qualquer letra A–H, deste ou de outro preset. Ficam neste navegador; exporte o arquivo para levá-los a outro computador ou compartilhá-los.", "在此保存单个节奏型（你正在编辑的节奏型的八条音轨），并可载入到任意字母 A–H，无论在此预设还是其他预设。它们保存在此浏览器中；导出文件即可带到其他电脑或分享。", "Храните здесь отдельные паттерны (восемь дорожек редактируемого паттерна) и загружайте в любую букву A–H, в этом или другом пресете. Они хранятся в этом браузере; экспортируйте файл, чтобы перенести на другой компьютер или поделиться."],
    ["(vacía)", "(empty)", "(vazia)", "（空）", "(пусто)"],
    ["Pattern {0}", "Pattern {0}", "Pattern {0}", "节奏型 {0}", "Паттерн {0}"],
    ["Pattern «{0}» guardado en la biblioteca.", "Pattern “{0}” saved to the library.", "Pattern «{0}» salvo na biblioteca.", "节奏型“{0}”已保存到库。", "Паттерн «{0}» сохранён в библиотеке."],
    ["Guardado solo hasta cerrar la página: el navegador no permite guardar aquí.", "Kept only until the page is closed: the browser does not allow saving here.", "Salvo apenas até fechar a página: o navegador não permite salvar aqui.", "仅在关闭页面前有效：浏览器不允许在此保存。", "Сохранено только до закрытия страницы: браузер не разрешает сохранение."],
    ["No hay un pattern elegido.", "No pattern is selected.", "Nenhum pattern escolhido.", "未选择节奏型。", "Паттерн не выбран."],
    ["Pattern «{0}» cargado en {1}.", "Pattern “{0}” loaded into {1}.", "Pattern «{0}» carregado em {1}.", "节奏型“{0}”已载入 {1}。", "Паттерн «{0}» загружен в {1}."],
    ["Pattern «{0}» borrado.", "Pattern “{0}” deleted.", "Pattern «{0}» apagado.", "节奏型“{0}”已删除。", "Паттерн «{0}» удалён."],
    ["La biblioteca está vacía.", "The library is empty.", "A biblioteca está vazia.", "库是空的。", "Библиотека пуста."],
    ["Biblioteca exportada ({0} patterns).", "Library exported ({0} patterns).", "Biblioteca exportada ({0} patterns).", "已导出库（{0} 个节奏型）。", "Библиотека экспортирована ({0} паттернов)."],
    ["No se pudo guardar el archivo.", "The file could not be saved.", "Não foi possível salvar o arquivo.", "无法保存文件。", "Не удалось сохранить файл."],
    ["El archivo no contiene patterns válidos.", "The file has no valid patterns.", "O arquivo não contém patterns válidos.", "文件不含有效节奏型。", "В файле нет допустимых паттернов."],
    ["Importados {0} patterns.", "Imported {0} patterns.", "Importados {0} patterns.", "已导入 {0} 个节奏型。", "Импортировано паттернов: {0}."]
  ].forEach(R);

  [["Ajustes de pantalla", "Display settings", "Ajustes de tela", "屏幕设置", "Настройки экрана"]].forEach(R);

  [
    ["Vaciar todo", "Clear everything", "Limpar tudo", "全部清空", "Очистить всё"],
    ["¿Vaciar todo y empezar en blanco? Se pierde lo que no hayas guardado.", "Clear everything and start blank? Anything you have not saved is lost.", "Limpar tudo e começar em branco? O que você não salvou será perdido.", "清空全部并从空白开始？未保存的内容将丢失。", "Очистить всё и начать с чистого листа? Несохранённое будет потеряно."],
    ["— Pizarra en blanco —", "— Blank slate —", "— Lousa em branco —", "— 空白画布 —", "— Чистый лист —"]
  ].forEach(R);

  [
    ["Perfil Ableton Live", "Ableton Live profile", "Perfil Ableton Live", "Ableton Live 配置", "Профиль Ableton Live"],
    ["Perfil Ableton Live (propuesta): busca un puerto MIDI virtual (loopMIDI, IAC o con «Ableton» en el nombre), manda la percusión por el canal 10, el bajo por el canal 1 y el arpegio por el canal 2, y activa el reloj. En Live, activa Track y Sync en las preferencias MIDI para ese puerto, y en cada pista MIDI elige «MIDI From» con el canal correspondiente. Las notas de la percusión siguen las de cada pista (la rejilla 36–51 del Drum Rack).", "Ableton Live profile (proposal): looks for a virtual MIDI port (loopMIDI, IAC or one with “Ableton” in its name), sends drums on channel 10, bass on channel 1 and the arpeggio on channel 2, and turns the clock on. In Live, turn on Track and Sync in the MIDI preferences for that port, and on each MIDI track choose “MIDI From” with the matching channel. Drum notes follow each track’s note (the 36–51 Drum Rack grid).", "Perfil Ableton Live (proposta): procura uma porta MIDI virtual (loopMIDI, IAC ou com «Ableton» no nome), envia a percussão no canal 10, o baixo no canal 1 e o arpejo no canal 2, e liga o relógio. No Live, ative Track e Sync nas preferências MIDI dessa porta e, em cada pista MIDI, escolha «MIDI From» com o canal correspondente. As notas da percussão seguem as de cada pista (a grade 36–51 do Drum Rack).", "Ableton Live 配置（建议）：查找虚拟 MIDI 端口（loopMIDI、IAC 或名称含“Ableton”），鼓走通道 10，贝斯走通道 1，琶音走通道 2，并开启时钟。在 Live 的 MIDI 偏好设置中为该端口开启 Track 和 Sync，并在每条 MIDI 轨道的“MIDI From”中选择对应通道。鼓的音符沿用各音轨的音符（Drum Rack 的 36–51 网格）。", "Профиль Ableton Live (предложение): ищет виртуальный MIDI-порт (loopMIDI, IAC или с «Ableton» в названии), отправляет ударные на канал 10, бас на канал 1, арпеджио на канал 2 и включает синхронизацию. В Live включите Track и Sync в настройках MIDI для этого порта, а на каждой MIDI-дорожке выберите «MIDI From» с нужным каналом. Ноты ударных берутся с дорожек (сетка Drum Rack 36–51)."],
    ["Perfil Ableton Live aplicado y salida «{0}» elegida.", "Ableton Live profile applied and output “{0}” chosen.", "Perfil Ableton Live aplicado e saída «{0}» escolhida.", "已应用 Ableton Live 配置并选择输出“{0}”。", "Профиль Ableton Live применён, выбран выход «{0}»."],
    ["Perfil Ableton Live aplicado. No encontré un puerto MIDI virtual: crea uno (loopMIDI en Windows, IAC en Mac) y elígelo en Salida.", "Ableton Live profile applied. I found no virtual MIDI port: create one (loopMIDI on Windows, IAC on Mac) and choose it in Output.", "Perfil Ableton Live aplicado. Não encontrei uma porta MIDI virtual: crie uma (loopMIDI no Windows, IAC no Mac) e escolha-a em Saída.", "已应用 Ableton Live 配置。未找到虚拟 MIDI 端口：请创建一个（Windows 用 loopMIDI，Mac 用 IAC）并在“输出”中选择。", "Профиль Ableton Live применён. Виртуальный MIDI-порт не найден: создайте его (loopMIDI в Windows, IAC в Mac) и выберите в «Выход»."]
  ].forEach(R);

  [
    ["Ciclo de intervalos", "Interval cycle", "Ciclo de intervalos", "音程循环", "Цикл интервалов"],
    ["Intervalo del ciclo", "Cycle interval", "Intervalo do ciclo", "循环音程", "Интервал цикла"],
    ["Semitono (12 notas)", "Semitone (12 notes)", "Semitom (12 notas)", "半音（12个音）", "Полутон (12 нот)"],
    ["Tono entero (6 notas)", "Whole tone (6 notes)", "Tom inteiro (6 notas)", "全音（6个音）", "Целый тон (6 нот)"],
    ["Tercera menor (4 notas)", "Minor third (4 notes)", "Terça menor (4 notas)", "小三度（4个音）", "Малая терция (4 ноты)"],
    ["Tercera mayor (3 notas)", "Major third (3 notes)", "Terça maior (3 notas)", "大三度（3个音）", "Большая терция (3 ноты)"],
    ["Cuarta (12 notas)", "Fourth (12 notes)", "Quarta (12 notas)", "四度（12个音）", "Кварта (12 нот)"],
    ["Tritono (2 notas)", "Tritone (2 notes)", "Trítono (2 notas)", "三全音（2个音）", "Тритон (2 ноты)"],
    ["Ciclo de intervalos: en vez de recorrer el acorde, el arpegio parte de la raíz del acorde que suena y salta de a un intervalo fijo, plegando las notas dentro de la octava. Con semitono recorre las 12 notas; con tono entero 6; con tercera menor 4 (el disminuido); con tercera mayor 3 (el aumentado); con cuarta las 12 en orden de cuartas; con tritono solo 2.", "Interval cycle: instead of walking through the chord, the arpeggio starts on the root of the sounding chord and jumps by a fixed interval, folding the notes inside the octave. With semitone it walks all 12 notes; with whole tone 6; with minor third 4 (the diminished); with major third 3 (the augmented); with fourth all 12 in the order of fourths; with tritone only 2.", "Ciclo de intervalos: em vez de percorrer o acorde, o arpejo parte da raiz do acorde que soa e salta por um intervalo fixo, dobrando as notas dentro da oitava. Com semitom percorre as 12 notas; com tom inteiro 6; com terça menor 4 (o diminuto); com terça maior 3 (o aumentado); com quarta as 12 na ordem de quartas; com trítono só 2.", "音程循环：琶音不再走和弦音，而是从当前和弦的根音出发，按固定音程跳进，并把音折叠到一个八度内。半音走全部 12 个音；全音 6 个；小三度 4 个（减和弦）；大三度 3 个（增和弦）；四度按四度顺序走 12 个音；三全音只有 2 个。", "Цикл интервалов: вместо обхода аккорда арпеджио берёт основной тон звучащего аккорда и прыгает на фиксированный интервал, сворачивая ноты в пределах октавы. Полутон проходит все 12 нот; целый тон — 6; малая терция — 4 (уменьшённый); большая терция — 3 (увеличенный); кварта — все 12 в порядке кварт; тритон — только 2."]
  ].forEach(R);

  [
    ["Rayos (ciclos)", "Rays (cycles)", "Raios (ciclos)", "射线（循环）", "Лучи (циклы)"],
    ["Hexágonos", "Hexagons", "Hexágonos", "六边形", "Шестиугольники"],
    ["Toro", "Torus", "Toro", "环面", "Тор"],
    ["Espejo (polo negativo)", "Mirror (negative pole)", "Espelho (polo negativo)", "镜像（负极）", "Зеркало (негативный полюс)"],
    ["Espejo: refleja las notas del bajo y del arpegio sobre el eje que pasa entre la tónica y la quinta (en Do: Do↔Sol, Re↔Fa, Mi↔Mi♭, La↔Si♭). Cambia el sonido interno, la salida MIDI y la exportación. El patrón dibujado no se modifica.", "Mirror: reflects the bass and arpeggio notes across the axis between the tonic and the fifth (in C: C↔G, D↔F, E↔E♭, A↔B♭). It changes the internal sound, the MIDI output and the export. The drawn pattern is not modified.", "Espelho: reflete as notas do baixo e do arpejo sobre o eixo entre a tônica e a quinta (em Dó: Dó↔Sol, Ré↔Fá, Mi↔Mi♭, Lá↔Si♭). Muda o som interno, a saída MIDI e a exportação. O padrão desenhado não é modificado.", "镜像：把贝斯和琶音的音沿着主音与五度之间的轴反射（C 调中：C↔G、D↔F、E↔E♭、A↔B♭）。它会改变内部声音、MIDI 输出和导出。绘制的节奏型不会被修改。", "Зеркало: отражает ноты баса и арпеджио относительно оси между тоникой и квинтой (в До: До↔Соль, Ре↔Фа, Ми↔Ми♭, Ля↔Си♭). Меняет внутренний звук, MIDI-выход и экспорт. Нарисованный паттерн не изменяется."],
    ["Espejo activo", "Mirror on", "Espelho ativo", "镜像已开启", "Зеркало включено"],
    ["Rayos: del centro (la tónica) salen once rayos y cada uno es un ciclo de intervalos: +1 y −1 semitono (cromático), ±2 tonos enteros, ±3 terceras menores, ±4 terceras mayores, ±5 cuartas y quintas, y arriba el tritono. Los puntos siguen cada ciclo hacia afuera. Dorado: cromático y tonos enteros; azul: terceras; verde: cuartas y quintas; rojo: tritono. Las notas de la escala se ven llenas y las del acorde que suena llevan borde blanco. Toca una nota para ponerla de tónica.", "Rays: eleven rays leave the centre (the tonic) and each is an interval cycle: +1 and −1 semitone (chromatic), ±2 whole tones, ±3 minor thirds, ±4 major thirds, ±5 fourths and fifths, and the tritone on top. The dots follow each cycle outwards. Gold: chromatic and whole tones; blue: thirds; green: fourths and fifths; red: tritone. Scale notes are filled and the notes of the sounding chord have a white border. Tap a note to make it the tonic.", "Raios: do centro (a tônica) saem onze raios e cada um é um ciclo de intervalos: +1 e −1 semitom (cromático), ±2 tons inteiros, ±3 terças menores, ±4 terças maiores, ±5 quartas e quintas, e em cima o trítono. Os pontos seguem cada ciclo para fora. Dourado: cromático e tons inteiros; azul: terças; verde: quartas e quintas; vermelho: trítono. As notas da escala aparecem cheias e as do acorde que soa têm borda branca. Toque numa nota para torná-la tônica.", "射线：从中心（主音）发出十一条射线，每条是一个音程循环：±1 半音（半音阶）、±2 全音、±3 小三度、±4 大三度、±5 四度和五度，顶部是三全音。圆点沿每个循环向外排列。金色：半音与全音；蓝色：三度；绿色：四度与五度；红色：三全音。音阶内的音为实心，当前和弦的音带白色边框。点按一个音可将其设为主音。", "Лучи: из центра (тоники) выходят одиннадцать лучей, каждый — цикл интервалов: ±1 полутон (хроматика), ±2 целых тона, ±3 малые терции, ±4 большие терции, ±5 кварты и квинты, а сверху тритон. Точки идут по каждому циклу наружу. Золотой: хроматика и целые тоны; синий: терции; зелёный: кварты и квинты; красный: тритон. Ноты гаммы закрашены, ноты звучащего аккорда с белой каймой. Нажмите ноту, чтобы сделать её тоникой."],
    ["Hexágonos: cada celda es una nota. Los seis vecinos de una celda son su quinta hacia cada lado, su tercera mayor hacia cada lado y su tercera menor hacia cada lado. El color indica el intervalo respecto a la tónica; las notas de la escala se ven llenas y las del acorde que suena llevan borde blanco. Toca una celda para ponerla de tónica.", "Hexagons: each cell is a note. The six neighbours of a cell are its fifth on each side, its major third on each side and its minor third on each side. Colour shows the interval from the tonic; scale notes are filled and the notes of the sounding chord have a white border. Tap a cell to make it the tonic.", "Hexágonos: cada célula é uma nota. Os seis vizinhos de uma célula são sua quinta para cada lado, sua terça maior para cada lado e sua terça menor para cada lado. A cor indica o intervalo em relação à tônica; as notas da escala aparecem cheias e as do acorde que soa têm borda branca. Toque numa célula para torná-la tônica.", "六边形：每个格子是一个音。一个格子的六个邻居是它两侧的五度、两侧的大三度和两侧的小三度。颜色表示与主音的音程；音阶内的音为实心，当前和弦的音带白色边框。点按一个格子可将其设为主音。", "Шестиугольники: каждая ячейка — нота. Шесть соседей ячейки — её квинта в обе стороны, большая терция в обе стороны и малая терция в обе стороны. Цвет показывает интервал от тоники; ноты гаммы закрашены, ноты звучащего аккорда с белой каймой. Нажмите ячейку, чтобы сделать её тоникой."],
    ["Toro: las 12 notas sobre un toro. Una quinta avanza sobre una espiral que da 3 vueltas en un sentido y 1 en el otro y cierra en 12 pasos (la línea dorada); tres terceras mayores cierran una vuelta. El triángulo blanco es el acorde que suena. Toca una nota para ponerla de tónica.", "Torus: the 12 notes on a torus. A fifth moves along a spiral that makes 3 turns one way and 1 the other and closes in 12 steps (the gold line); three major thirds close one turn. The white triangle is the sounding chord. Tap a note to make it the tonic.", "Toro: as 12 notas sobre um toro. Uma quinta avança sobre uma espiral que dá 3 voltas num sentido e 1 no outro e fecha em 12 passos (a linha dourada); três terças maiores fecham uma volta. O triângulo branco é o acorde que soa. Toque numa nota para torná-la tônica.", "环面：12 个音排列在一个环面上。一个五度沿着一条螺旋线前进，这条线一个方向绕 3 圈、另一个方向绕 1 圈，12 步闭合（金色线）；三个大三度闭合一圈。白色三角形是当前和弦。点按一个音可将其设为主音。", "Тор: 12 нот на торе. Квинта идёт по спирали, которая делает 3 оборота в одну сторону и 1 в другую и замыкается за 12 шагов (золотая линия); три большие терции замыкают один оборот. Белый треугольник — звучащий аккорд. Нажмите ноту, чтобы сделать её тоникой."]
  ].forEach(R);

  function tr(k) {
    var d = I18N[LANG], s = (d && d[k] !== undefined) ? d[k] : k;
    for (var i = 1; i < arguments.length; i++) s = s.split("{" + (i - 1) + "}").join(String(arguments[i]));
    return s;
  }
  /* Traduce el texto estático de la página (el original en español queda guardado en cada nodo) */
  function i18nStatic() {
    var w = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT), n, list = [];
    while ((n = w.nextNode())) list.push(n);
    list.forEach(function (n) {
      var p = n.parentNode;
      if (!p || /^(SCRIPT|STYLE)$/.test(p.tagName)) return;
      if (n.__es === undefined) { var t = n.data.trim(); if (!t) return; n.__es = t; n.__cur = n.data; }
      if (n.data !== n.__cur) return;
      var lead = n.data.match(/^\s*/)[0], trail = n.data.match(/\s*$/)[0], nv = lead + tr(n.__es) + trail;
      n.data = nv; n.__cur = nv;
    });
    Array.prototype.forEach.call(document.querySelectorAll("[placeholder],[aria-label],[label]"), function (el) {
      if (el.__esA === undefined) {
        el.__esA = {};
        ["placeholder", "aria-label", "label"].forEach(function (a) { if (el.hasAttribute(a)) el.__esA[a] = el.getAttribute(a); });
        el.__esLive = true;
      }
      if (el.__esLive) Object.keys(el.__esA).forEach(function (a) { el.setAttribute(a, tr(el.__esA[a])); });
    });
    document.documentElement.setAttribute("lang", LANG);
  }

  /* ---------- Pistas (de afuera hacia adentro) ---------- */
  var TRACKS = [
    { id: "clave",   name: "Clave",          color: "#f2c14e", snd: "clave", note: 75 },
    { id: "conga",   name: "Conga",          color: "#2dd4bf", snd: "conga", note: 63 },
    { id: "campana", name: "Campana",        color: "#ff6b6b", snd: "bell",  note: 56 },
    { id: "hatO",    name: "Hi-hat abierto", color: "#b8a1ff", snd: "ohat",  note: 46 },
    { id: "hatC",    name: "Hi-hat cerrado", color: "#f472b6", snd: "hat",   note: 42 },
    { id: "clap",    name: "Clap",           color: "#84cc16", snd: "clap",  note: 39 },
    { id: "caja",    name: "Caja",           color: "#fb923c", snd: "snare", note: 38 },
    { id: "bombo",   name: "Bombo",          color: "#60a5fa", snd: "kick",  note: 36 }
  ];

  /* ---------- Patrones ---------- */
  function euclid(n, k) {
    var a = [];
    for (var i = 0; i < n; i++) a.push(((i * k) % n) < k ? 1 : 0);
    return a;
  }
  function fromPos(n, list) {
    var a = [];
    for (var i = 0; i < n; i++) a.push(0);
    list.forEach(function (p) { a[p - 1] = 1; });
    return a;
  }
  function P(n, list) { return { steps: n, base: fromPos(n, list), rot: 0 }; }
  function E(n, k, rot) { return { steps: n, base: euclid(n, k), rot: rot || 0 }; }
  function allSteps(n) { var a = []; for (var i = 1; i <= n; i++) a.push(i); return a; }
  function S(cat, name, bpm, t, beats) { return { cat: cat, name: name, bpm: bpm, beats: beats || 4, t: t }; }

  var K4 = [1, 5, 9, 13], OFF = [3, 7, 11, 15], BP = [5, 13];
  var EIGHTH = [1, 3, 5, 7, 9, 11, 13, 15], EVEN = [2, 4, 6, 8, 10, 12, 14, 16], SIX = allSteps(16);

  /* PROPUESTO: patrones de referencia escritos para esta herramienta; ajusta lo que no coincida con tu oído. */
  var SCENES = {
    rumba: S("Latinos y afro", "Clave de rumba", 100, {
      clave: P(16, [1, 4, 8, 11, 13]), conga: P(16, [4, 7, 8, 12, 15, 16]), campana: P(8, [1, 3, 5, 7]),
      hatC: E(16, 8), bombo: P(16, [1, 9]), caja: P(16, [5, 13]) }),
    son: S("Latinos y afro", "Clave de son", 100, {
      clave: P(16, [1, 4, 7, 11, 13]), conga: P(16, [4, 7, 8, 12, 15, 16]), campana: P(8, [1, 3, 5, 7]),
      hatC: E(16, 8), bombo: P(16, [1, 9]), caja: P(16, [5, 13]) }),
    bossa: S("Latinos y afro", "Bossa nova", 92, {
      clave: P(16, [1, 4, 7, 11, 14]), conga: P(16, [3, 7, 11, 15]), campana: P(8, [2, 4, 6, 8]),
      hatC: E(16, 16), bombo: P(16, [1, 4, 9, 12]) }),
    bembe: S("Latinos y afro", "Bembé (12/8)", 96, {
      clave: P(12, [1, 3, 5, 6, 8, 10, 12]), conga: E(12, 5), campana: P(12, [1, 4, 7, 10]),
      hatC: E(12, 6), bombo: P(12, [1, 7]), caja: P(12, [4, 10]) }),


    house: S("House", "House clásico", 124, {
      bombo: P(16, K4), clap: P(16, BP), hatO: P(16, OFF), hatC: P(16, EVEN) }),
    deep: S("House", "Deep house", 120, {
      bombo: P(16, K4), clap: P(16, BP), hatO: P(16, OFF), hatC: E(16, 7), conga: E(16, 3, 2) }),
    tech: S("House", "Tech house", 126, {
      bombo: P(16, K4), clap: P(16, BP), hatO: P(16, OFF), hatC: E(16, 10), conga: P(16, [4, 7, 12, 15]), campana: P(16, [7, 15]) }),
    afro: S("House", "Afro house", 122, {
      bombo: P(16, K4), clap: P(16, BP), hatO: P(16, OFF), hatC: E(16, 11),
      conga: P(16, [4, 7, 8, 12, 15, 16]), campana: P(16, [1, 4, 7, 11, 14]) }),

    techno: S("Techno", "Techno", 132, {
      bombo: P(16, K4), clap: P(16, BP), hatO: P(16, OFF), hatC: P(16, SIX), clave: E(16, 3) }),
    minimal: S("Techno", "Minimal techno", 128, {
      bombo: P(16, K4), clap: P(16, [13]), hatO: P(16, [8, 16]), hatC: P(16, [3, 6, 11, 14]), conga: E(16, 5, 2) }),
    industrial: S("Techno", "Industrial techno", 140, {
      bombo: P(16, [1, 5, 9, 11, 13]), caja: P(16, BP), hatC: P(16, SIX), campana: P(16, [4, 12]) }),

    trance: S("Trance y progresivo", "Trance", 138, {
      bombo: P(16, K4), clap: P(16, BP), hatO: P(16, OFF), hatC: P(16, SIX) }),
    prog: S("Trance y progresivo", "Progressive house", 126, {
      bombo: P(16, K4), clap: P(16, BP), hatO: P(16, OFF), hatC: E(16, 8), campana: P(16, [8, 16]) }),

    breakbeat: S("Breaks", "Breakbeat", 130, {
      bombo: P(16, [1, 11]), caja: P(16, BP), hatC: P(16, EIGHTH), hatO: P(16, [16]) }),
    bigbeat: S("Breaks", "Big beat", 120, {
      bombo: P(16, [1, 7, 11]), caja: P(16, BP), clap: P(16, BP), hatC: E(16, 8) }),

    dnb: S("Drum & bass y jungle", "Drum & bass", 174, {
      bombo: P(16, [1, 11]), caja: P(16, BP), hatC: P(16, EIGHTH) }),
    jungle: S("Drum & bass y jungle", "Jungle", 165, {
      bombo: P(16, [1, 11]), caja: P(16, [5, 8, 13]), hatC: E(16, 12), conga: P(16, [3, 7, 10, 15]) }),

    garage: S("UK garage", "2-step", 130, {
      bombo: P(16, [1, 11]), clap: P(16, BP), hatC: E(16, 10), hatO: P(16, [8, 16]) }),

    boombap: S("Hip hop y trap", "Boom bap", 90, {
      bombo: P(16, [1, 8, 11]), caja: P(16, BP), hatC: P(16, EIGHTH) }),
    trap: S("Hip hop y trap", "Trap", 140, {
      bombo: P(16, [1, 8, 11]), caja: P(16, [9]), clap: P(16, [9]), hatC: P(16, SIX), hatO: P(16, [16]) }),

    dub: S("Dub y bass", "Dub (one drop)", 70, {
      bombo: P(16, [9]), caja: P(16, [9]), hatC: P(16, EIGHTH) }),
    dubstep: S("Dub y bass", "Dubstep (half-time)", 140, {
      bombo: P(16, [1, 11]), caja: P(16, [9]), clap: P(16, [9]), hatC: P(16, OFF), hatO: P(16, [16]) }),

    dembow: S("Urbano latino", "Dembow", 95, {
      bombo: P(16, K4), caja: P(16, [4, 7, 12, 15]), hatC: P(16, EIGHTH) }),

    electro: S("Electro y synth", "Electro", 128, {
      bombo: P(16, [1, 4, 11]), caja: P(16, BP), clap: P(16, BP), hatC: E(16, 8, 1) }),
    synthwave: S("Electro y synth", "Synthwave", 100, {
      bombo: P(16, K4), caja: P(16, BP), hatC: P(16, EIGHTH) }),
    electroclash: S("Electro y synth", "Electroclash", 120, {
      bombo: P(16, K4), clap: P(16, BP), hatC: P(16, OFF), hatO: P(16, [16]) }),

    poli: S("Euclidiano y poliritmo", "Poliritmo euclidiano", 110, {
      clave: E(16, 5), conga: E(12, 5), campana: E(10, 3), hatO: E(14, 3), hatC: E(7, 4), clap: E(5, 2), caja: E(9, 4), bombo: E(8, 3) }),
    cinquillo: S("Euclidiano y poliritmo", "Cinquillo (8)", 100, {
      clave: P(8, [1, 3, 4, 6, 7]), conga: E(8, 3), bombo: P(8, [1, 5]), hatC: E(8, 8) }),
    tresillo: S("Euclidiano y poliritmo", "Tresillo E(3,8)", 100, {
      clave: E(8, 3), bombo: E(8, 3), hatC: E(8, 8), caja: P(8, [5]) })
  };

  var state = {
    bpm: 100, beats: 4, vol: 0.8, playing: false, sel: 0, sync: "int",
    tracks: TRACKS.map(function (t) {
      return { id: t.id, name: t.name, color: t.color, snd: t.snd, note: t.note, steps: 16, base: euclid(16, 0), rot: 0, mute: false, nextK: 0,
        kit: "base", vol: 1, panv: 0, pitch: 0, dec: 1, rev: false, buf: null, bufRev: null, sampleName: "", sampleKey: null, g: null, p: null };
    })
  };

  var LETTERS = "ABCDEFGH";
  /* ---------- Bajo ---------- */
  var NOTE_ES = ["Do", "Do♯", "Re", "Re♯", "Mi", "Fa", "Fa♯", "Sol", "Sol♯", "La", "La♯", "Si"];
  var SCALES = { min: [0, 2, 3, 5, 7, 8, 10], maj: [0, 2, 4, 5, 7, 9, 11], dor: [0, 2, 3, 5, 7, 9, 10], phr: [0, 1, 3, 5, 7, 8, 10], hmin: [0, 2, 3, 5, 7, 8, 11], loc: [0, 1, 3, 5, 6, 8, 10], phrd: [0, 1, 4, 5, 7, 8, 10] };
  var PROGS = [
    { id: "m1", g: "Menor", sc: "min", name: "i – VI – III – VII", d: [0, 5, 2, 6] },
    { id: "m2", g: "Menor", sc: "min", name: "i – iv – v – i", d: [0, 3, 4, 0] },
    { id: "m3", g: "Menor", sc: "min", name: "i – VII – VI – VII", d: [0, 6, 5, 6] },
    { id: "m4", g: "Menor", sc: "min", name: "i – VI – VII – i", d: [0, 5, 6, 0] },
    { id: "m5", g: "Menor", sc: "min", name: "i (pedal)", d: [0] },
    { id: "M1", g: "Mayor", sc: "maj", name: "I – V – vi – IV", d: [0, 4, 5, 3] },
    { id: "M2", g: "Mayor", sc: "maj", name: "I – IV – V – I", d: [0, 3, 4, 0] },
    { id: "M3", g: "Mayor", sc: "maj", name: "I – vi – IV – V", d: [0, 5, 3, 4] },
    { id: "M4", g: "Mayor", sc: "maj", name: "ii – V – I – I", d: [1, 4, 0, 0] },
    { id: "d1", g: "Dórico", sc: "dor", name: "i – IV", d: [0, 3] },
    { id: "f1", g: "Frigio", sc: "phr", name: "i – ♭II", d: [0, 1] },
    { id: "f2", g: "Frigio", sc: "phr", name: "i – ♭II – i – ♭VII", d: [0, 1, 0, 6] },
    { id: "t1", g: "Tensión", sc: "loc", name: "i° – ♭II – i° – ♭V", d: [0, 1, 0, 4] },
    { id: "t2", g: "Tensión", sc: "phrd", name: "I – ♭II – I – ♭vii", d: [0, 1, 0, 6] },
    { id: "t3", g: "Tensión", sc: "phr", name: "i – ♭II – v° – i", d: [0, 1, 4, 0] },
    { id: "t4", g: "Tensión", sc: "loc", name: "i° – ♭III – ♭V – i°", d: [0, 2, 4, 0] },
    { id: "t5", g: "Tensión", sc: "hmin", name: "i – ii° – V – i", d: [0, 1, 4, 0] },
    { id: "t6", g: "Tensión", sc: "loc", name: "i° – ♭V (tritono)", d: [0, 4] }
  ];
  var BPATS = {
    sem: { n: "Semitono nervioso", p: [1, 3, 4, 7, 9, 11, 12, 15], a: [1, 9, 12], g: { 3: 1, 4: 1, 11: 1, 12: 1 } },
    trit: { n: "Tritono pulsante", p: [1, 3, 5, 7, 9, 11, 13, 15], a: [1, 9], g: { 5: 4, 13: 4 } },
    tsub: { n: "Sub con tritono", p: [1, 4, 7, 11, 14], a: [1, 11], g: { 4: 4, 11: 1 } },
    corcheas: { n: "Corcheas", p: [1, 3, 5, 7, 9, 11, 13, 15], a: [1, 9] },
    contra: { n: "Contratiempos", p: [3, 7, 11, 15], a: [] },
    sinc: { n: "Sincopado", p: [1, 4, 7, 9, 12, 15], a: [1, 9] },
    tresillo: { n: "Tresillo", p: [1, 4, 7, 11, 14], a: [1] },
    motor: { n: "Motor en semicorcheas", p: allSteps(16), a: [1, 5, 9, 13] }
  };
  var bass = { on: false, root: 9, oct: 2, prog: "m1", cpc: 1, steps: 16, base: [], deg: [], acc: "oct", wave: "saw", cut: 0.45, res: 0.3, env: 0.6, dec: 0.35, glide: 0, vol: 0.8, ch: 1, nextK: 0, g: null, last: null, pat: "", tun: "eq", neg: false };
  (function () { for (var i = 0; i < 16; i++) bass.base.push(0); [1, 4, 7, 9, 12, 15].forEach(function (p) { bass.base[p - 1] = 1; }); bass.base[0] = 2; bass.base[8] = 2; bass.pat = "sinc"; bass.deg = []; for (var j2 = 0; j2 < 16; j2++) bass.deg.push(0); })();
  function progOf(id) { var r = PROGS[0]; PROGS.forEach(function (x) { if (x.id === id) r = x; }); return r; }
  function chordIdxAt(cyc) { return Math.floor(cyc / bass.cpc) % progOf(bass.prog).d.length; }
  function degSemi(pg, absDeg) { return SCALES[pg.sc][((absDeg % 7) + 7) % 7] + 12 * Math.floor(absDeg / 7); }
  function bassRootNote(cyc) { var pg = progOf(bass.prog); return 12 * (bass.oct + 1) + bass.root + degSemi(pg, pg.d[chordIdxAt(cyc)]); }
  /* Espejo (polo negativo): refleja cada nota sobre el eje entre la tónica y la quinta, conservando el registro */
  function negNote(n) { if (!bass.neg) return n; var rel = mod(n - bass.root, 12); return n - rel + mod(7 - rel, 12); }
  function bassNoteFor(cyc, step) {
    var pg = progOf(bass.prog), r = pg.d[chordIdxAt(cyc)], st = bass.base[step];
    return negNote(12 * (bass.oct + 1) + bass.root + degSemi(pg, r + (bass.deg[step] || 0)) + (st === 2 ? (bass.acc === "fifth" ? 7 : 12) : 0));
  }
  function mtof(n) { return 440 * Math.pow(2, (n - 69) / 12); }
  /* Temperamento justo de 5 límites respecto a la tónica del bajo: desviación en centésimos de cada semitono sobre la afinación igual */
  var JUST_C = [0, 11.7313, 3.91, 15.6413, -13.6863, -1.955, -9.7763, 1.955, 13.6863, -15.6413, -3.91, -11.7313];
  function tunedFreq(n) { var f = mtof(n); if (bass.tun === "just") f *= Math.pow(2, JUST_C[mod(Math.round(n) - bass.root, 12)] / 1200); return f; }
  state.mode = "loop"; state.cur = 0; state.queued = null;
  state.song = [{ pat: 0, reps: 1 }];
  state.patterns = [];
  for (var pi = 0; pi < 8; pi++) state.patterns.push(TRACKS.map(function () { return { steps: 16, base: euclid(16, 0), rot: 0 }; }));
  var sch = { cycle: 0, pos: null };

  function mod(a, n) { return ((a % n) + n) % n; }
  function isActive(t, i) { var b = (t.mut && t.mutBase === t.base) ? t.mut : t.base; return !!b[mod(i - t.rot, t.steps)]; }
  function count(t) { return t.base.reduce(function (a, b) { return a + b; }, 0); }

  /* ---------- Audio ---------- */
  var ctx = null, master = null, noiseBuf = null, OUT = null;
  function initAudio() {
    if (ctx) return;
    var AC = window.AudioContext || window.webkitAudioContext;
    ctx = new AC();
    master = ctx.createGain();
    var comp = ctx.createDynamicsCompressor();
    master.connect(comp); comp.connect(ctx.destination);
    master.gain.value = state.vol;
    bass.g = ctx.createGain(); bass.g.gain.value = bass.vol * 0.7; bass.g.connect(master);
    arp.g = ctx.createGain(); arp.g.gain.value = arp.vol * 0.45; arp.g.connect(master);
    var len = ctx.sampleRate;
    noiseBuf = ctx.createBuffer(1, len, ctx.sampleRate);
    var d = noiseBuf.getChannelData(0);
    for (var i = 0; i < len; i++) d[i] = Math.random() * 2 - 1;
    state.tracks.forEach(function (t) {
      t.g = ctx.createGain();
      t.p = ctx.createStereoPanner ? ctx.createStereoPanner() : null;
      if (t.p) { t.g.connect(t.p); t.p.connect(master); } else { t.g.connect(master); }
      applyMix(t);
    });
    if (aud.master && ctx.setSinkId) ctx.setSinkId(aud.master).catch(function () { /* ignorar */ });
    routeAll();
  }
  function applyMix(t) {
    if (!t.g) return;
    t.g.gain.value = t.vol;
    if (t.p) t.p.pan.value = t.panv;
  }
  function env(g, t, peak, dec) {
    g.gain.setValueAtTime(0.0001, t);
    g.gain.exponentialRampToValueAtTime(peak, t + 0.002);
    g.gain.exponentialRampToValueAtTime(0.0001, t + dec);
  }
  function osc(type, f0, f1, t, dec, peak) {
    var o = ctx.createOscillator(), g = ctx.createGain();
    o.type = type; o.frequency.setValueAtTime(f0, t);
    if (f1) o.frequency.exponentialRampToValueAtTime(f1, t + dec);
    env(g, t, peak, dec);
    o.connect(g); g.connect(OUT);
    o.start(t); o.stop(t + dec + 0.05);
  }
  function noise(t, dec, peak, ftype, freq, q) {
    var s = ctx.createBufferSource(), f = ctx.createBiquadFilter(), g = ctx.createGain();
    s.buffer = noiseBuf; f.type = ftype; f.frequency.value = Math.min(16000, freq); f.Q.value = q || 1;
    env(g, t, peak, dec);
    s.connect(f); f.connect(g); g.connect(OUT);
    s.start(t, Math.random() * 0.5); s.stop(t + dec + 0.05);
  }
  function metal(t, dec, peak, pf) {
    var hp = ctx.createBiquadFilter(), g = ctx.createGain();
    hp.type = "highpass"; hp.frequency.value = Math.min(16000, 7000 * pf);
    env(g, t, peak, dec);
    hp.connect(g); g.connect(OUT);
    [205.3, 304.4, 369.6, 522.7, 540, 800].forEach(function (fr) {
      var o = ctx.createOscillator(); o.type = "square"; o.frequency.value = fr * pf;
      o.connect(hp); o.start(t); o.stop(t + dec + 0.05);
    });
  }
  function clapBurst(t, pf, df) {
    noise(t, 0.02, 0.5, "bandpass", 1300 * pf, 1.1); noise(t + 0.011, 0.02, 0.5, "bandpass", 1300 * pf, 1.1);
    noise(t + 0.022, 0.02, 0.5, "bandpass", 1300 * pf, 1.1); noise(t + 0.033, 0.14 * df, 0.45, "bandpass", 1250 * pf, 0.9);
  }
  function cowbell(t, pf, df, dec) {
    var f = ctx.createBiquadFilter(); f.type = "bandpass"; f.frequency.value = Math.min(16000, 1100 * pf); f.Q.value = 0.9; f.connect(OUT);
    [540, 810].forEach(function (fr) {
      var o = ctx.createOscillator(), g = ctx.createGain();
      o.type = "square"; o.frequency.value = fr * pf; env(g, t, 0.22, dec * df);
      o.connect(g); g.connect(f); o.start(t); o.stop(t + dec * df + 0.08);
    });
  }

  /* ---------- Herramientas para kits potentes: saturación, bit-crush, gate, FM y parciales ---------- */
  var SATC = {}, CRUSH = {};
  function satCurve(k) { if (!SATC[k]) { var c = new Float32Array(2048), tk = Math.tanh(k); for (var i = 0; i < 2048; i++) c[i] = Math.tanh((i / 1023.5 - 1) * k) / tk; SATC[k] = c; } return SATC[k]; }
  function crushCurve(l) { if (!CRUSH[l]) { var c = new Float32Array(2048); for (var i = 0; i < 2048; i++) c[i] = Math.round((i / 1023.5 - 1) * l) / l; CRUSH[l] = c; } return CRUSH[l]; }
  function shaper(curve) { var w = ctx.createWaveShaper(); w.curve = curve; w.oversample = "2x"; return w; }
  function oscS(type, f0, f1, t, dec, peak, curve) {
    var o = ctx.createOscillator(), g = ctx.createGain();
    o.type = type; o.frequency.setValueAtTime(f0, t); if (f1) o.frequency.exponentialRampToValueAtTime(f1, t + dec);
    env(g, t, peak, dec);
    if (curve) { var w = shaper(curve); o.connect(w); w.connect(g); } else o.connect(g);
    g.connect(OUT); o.start(t); o.stop(t + dec + 0.05);
  }
  function noiseS(t, dec, peak, ftype, freq, q, curve) {
    var s = ctx.createBufferSource(), f = ctx.createBiquadFilter(), g = ctx.createGain();
    s.buffer = noiseBuf; f.type = ftype; f.frequency.value = Math.min(16000, freq); f.Q.value = q || 1;
    env(g, t, peak, dec);
    s.connect(f);
    if (curve) { var w = shaper(curve); f.connect(w); w.connect(g); } else f.connect(g);
    g.connect(OUT); s.start(t, Math.random() * 0.5); s.stop(t + dec + 0.05);
  }
  function noiseG(t, hold, peak, ftype, freq, q, curve) {
    var s = ctx.createBufferSource(), f = ctx.createBiquadFilter(), g = ctx.createGain();
    s.buffer = noiseBuf; f.type = ftype; f.frequency.value = Math.min(16000, freq); f.Q.value = q || 1;
    g.gain.setValueAtTime(0.0001, t); g.gain.linearRampToValueAtTime(peak, t + 0.002);
    g.gain.exponentialRampToValueAtTime(peak * 0.45, t + hold - 0.003); g.gain.setValueAtTime(0.0001, t + hold);
    s.connect(f);
    if (curve) { var w = shaper(curve); f.connect(w); w.connect(g); } else f.connect(g);
    g.connect(OUT); s.start(t, Math.random() * 0.5); s.stop(t + hold + 0.03);
  }
  function fm(t, fc, ratio, idx, dec, peak) {
    var c = ctx.createOscillator(), m = ctx.createOscillator(), mg = ctx.createGain(), g = ctx.createGain();
    c.type = "sine"; m.type = "sine"; c.frequency.setValueAtTime(fc, t); m.frequency.setValueAtTime(fc * ratio, t);
    mg.gain.setValueAtTime(idx * fc, t); mg.gain.exponentialRampToValueAtTime(Math.max(1, idx * fc * 0.01), t + dec);
    env(g, t, peak, dec); m.connect(mg); mg.connect(c.frequency); c.connect(g); g.connect(OUT);
    c.start(t); m.start(t); c.stop(t + dec + 0.05); m.stop(t + dec + 0.05);
  }
  function partials(t, list, dec, peak, curve) {
    list.forEach(function (p) {
      var o = ctx.createOscillator(), g = ctx.createGain(), d = dec * p[2];
      o.type = "sine"; o.frequency.setValueAtTime(p[0], t); env(g, t, peak * p[1], d);
      if (curve) { var w = shaper(curve); o.connect(w); w.connect(g); } else o.connect(g);
      g.connect(OUT); o.start(t); o.stop(t + d + 0.05);
    });
  }

  /* Kits sintéticos: cada función recibe (tiempo, factor de afinación, factor de decay) */
  var KITS = {
    base: {
      kick:  function (t, pf, df) { osc("sine", 150 * pf, 42 * pf, t, 0.28 * df, 1.0); },
      snare: function (t, pf, df) { noise(t, 0.16 * df, 0.6, "bandpass", 1900 * pf, 0.8); osc("triangle", 190 * pf, 130 * pf, t, 0.1 * df, 0.45); },
      hat:   function (t, pf, df) { noise(t, 0.05 * df, 0.28, "highpass", 7500 * pf, 0.7); },
      ohat:  function (t, pf, df) { noise(t, 0.26 * df, 0.26, "highpass", 7000 * pf, 0.7); },
      clap:  function (t, pf, df) { clapBurst(t, pf, df); },
      clave: function (t, pf, df) { osc("sine", 2500 * pf, 2450 * pf, t, 0.09 * df, 0.8); osc("triangle", 1250 * pf, 0, t, 0.05 * df, 0.25); },
      conga: function (t, pf, df) { osc("sine", 330 * pf, 200 * pf, t, 0.2 * df, 0.85); noise(t, 0.03 * df, 0.12, "bandpass", 1800 * pf, 1.2); },
      bell:  function (t, pf, df) { cowbell(t, pf, df, 0.22); }
    },
    k808: {
      kick:  function (t, pf, df) { osc("sine", 120 * pf, 46 * pf, t, 0.75 * df, 1.0); noise(t, 0.012, 0.25, "lowpass", 3000, 0.7); },
      snare: function (t, pf, df) { osc("triangle", 185 * pf, 150 * pf, t, 0.18 * df, 0.5); noise(t, 0.22 * df, 0.5, "highpass", 1500 * pf, 0.7); },
      hat:   function (t, pf, df) { metal(t, 0.06 * df, 0.18, pf); },
      ohat:  function (t, pf, df) { metal(t, 0.34 * df, 0.16, pf); },
      clap:  function (t, pf, df) { clapBurst(t, pf, df * 1.6); },
      clave: function (t, pf, df) { osc("sine", 2400 * pf, 0, t, 0.12 * df, 0.7); },
      conga: function (t, pf, df) { osc("sine", 250 * pf, 170 * pf, t, 0.32 * df, 0.8); },
      bell:  function (t, pf, df) { cowbell(t, pf, df, 0.4); }
    }
  };
  KITS.seco = {};
  Object.keys(KITS.base).forEach(function (k) {
    KITS.seco[k] = function (t, pf, df) { KITS.base[k](t, pf, df * 0.5); };
  });

  /* Kits clásicos: aproximaciones sintetizadas (no son los sonidos originales) */
  KITS.k909 = {
    kick:  function (t, pf, df) { osc("sine", 190 * pf, 48 * pf, t, 0.42 * df, 1.0); osc("triangle", 120 * pf, 50 * pf, t, 0.12 * df, 0.35); noise(t, 0.012, 0.3, "lowpass", 4000, 0.7); },
    snare: function (t, pf, df) { osc("triangle", 200 * pf, 150 * pf, t, 0.12 * df, 0.5); osc("triangle", 330 * pf, 220 * pf, t, 0.08 * df, 0.3); noise(t, 0.22 * df, 0.6, "highpass", 1700 * pf, 0.7); },
    hat:   function (t, pf, df) { metal(t, 0.045 * df, 0.2, pf * 1.15); },
    ohat:  function (t, pf, df) { metal(t, 0.32 * df, 0.18, pf * 1.15); },
    clap:  function (t, pf, df) { clapBurst(t, pf * 1.05, df * 1.3); },
    clave: function (t, pf, df) { osc("square", 1750 * pf, 1700 * pf, t, 0.035 * df, 0.3); osc("sine", 1750 * pf, 0, t, 0.06 * df, 0.5); noise(t, 0.02 * df, 0.15, "bandpass", 3500 * pf, 1.5); },
    conga: function (t, pf, df) { osc("sine", 220 * pf, 120 * pf, t, 0.32 * df, 0.85); noise(t, 0.02, 0.1, "bandpass", 1500 * pf, 1.2); },
    bell:  function (t, pf, df) { cowbell(t, pf * 1.1, df, 0.3); }
  };
  KITS.k707 = {
    kick:  function (t, pf, df) { osc("sine", 140 * pf, 56 * pf, t, 0.22 * df, 1.0); noise(t, 0.01, 0.35, "lowpass", 3500, 0.7); },
    snare: function (t, pf, df) { osc("triangle", 230 * pf, 170 * pf, t, 0.09 * df, 0.5); noise(t, 0.13 * df, 0.55, "highpass", 1900 * pf, 0.8); },
    hat:   function (t, pf, df) { metal(t, 0.035 * df, 0.2, pf * 1.3); },
    ohat:  function (t, pf, df) { metal(t, 0.2 * df, 0.17, pf * 1.3); },
    clap:  function (t, pf, df) { clapBurst(t, pf * 1.15, df * 0.9); },
    clave: function (t, pf, df) { osc("sine", 2200 * pf, 2150 * pf, t, 0.06 * df, 0.75); },
    conga: function (t, pf, df) { osc("sine", 300 * pf, 240 * pf, t, 0.18 * df, 0.8); noise(t, 0.015, 0.1, "bandpass", 2000 * pf, 1.2); },
    bell:  function (t, pf, df) { cowbell(t, pf * 1.15, df, 0.18); }
  };
  KITS.k606 = {
    kick:  function (t, pf, df) { osc("sine", 95 * pf, 52 * pf, t, 0.2 * df, 0.9); },
    snare: function (t, pf, df) { osc("triangle", 260 * pf, 200 * pf, t, 0.06 * df, 0.4); noise(t, 0.09 * df, 0.5, "bandpass", 3000 * pf, 0.9); },
    hat:   function (t, pf, df) { noise(t, 0.03 * df, 0.22, "highpass", 9000 * pf, 0.7); metal(t, 0.03 * df, 0.08, pf * 1.4); },
    ohat:  function (t, pf, df) { noise(t, 0.18 * df, 0.2, "highpass", 8000 * pf, 0.7); },
    clap:  function (t, pf, df) { clapBurst(t, pf * 1.2, df * 0.6); },
    clave: function (t, pf, df) { osc("sine", 1800 * pf, 0, t, 0.05 * df, 0.7); },
    conga: function (t, pf, df) { osc("sine", 200 * pf, 150 * pf, t, 0.15 * df, 0.75); },
    bell:  function (t, pf, df) { cowbell(t, pf * 1.3, df, 0.15); }
  };
  KITS.linn = {
    kick:  function (t, pf, df) { osc("sine", 130 * pf, 50 * pf, t, 0.3 * df, 1.0); osc("triangle", 90 * pf, 50 * pf, t, 0.1 * df, 0.3); noise(t, 0.008, 0.3, "lowpass", 2500, 0.7); },
    snare: function (t, pf, df) { osc("triangle", 220 * pf, 140 * pf, t, 0.15 * df, 0.5); noise(t, 0.25 * df, 0.55, "bandpass", 1400 * pf, 0.7); },
    hat:   function (t, pf, df) { noise(t, 0.06 * df, 0.26, "highpass", 8000 * pf, 0.7); },
    ohat:  function (t, pf, df) { noise(t, 0.35 * df, 0.24, "highpass", 7500 * pf, 0.7); },
    clap:  function (t, pf, df) { clapBurst(t, pf, df); },
    clave: function (t, pf, df) { osc("sine", 2400 * pf, 2350 * pf, t, 0.07 * df, 0.7); osc("triangle", 1200 * pf, 0, t, 0.04 * df, 0.2); },
    conga: function (t, pf, df) { osc("sine", 400 * pf, 300 * pf, t, 0.25 * df, 0.85); noise(t, 0.02, 0.1, "bandpass", 1800 * pf, 1.2); },
    bell:  function (t, pf, df) { cowbell(t, pf, df, 0.25); }
  };
  KITS.cr78 = {
    kick:  function (t, pf, df) { osc("sine", 110 * pf, 60 * pf, t, 0.25 * df, 0.9); },
    snare: function (t, pf, df) { osc("sine", 200 * pf, 170 * pf, t, 0.1 * df, 0.4); noise(t, 0.14 * df, 0.45, "bandpass", 2500 * pf, 0.9); },
    hat:   function (t, pf, df) { metal(t, 0.05 * df, 0.17, pf * 0.9); },
    ohat:  function (t, pf, df) { metal(t, 0.25 * df, 0.15, pf * 0.9); },
    clap:  function (t, pf, df) { noise(t, 0.08 * df, 0.45, "bandpass", 1500 * pf, 1.1); },
    clave: function (t, pf, df) { osc("sine", 2500 * pf, 2480 * pf, t, 0.08 * df, 0.8); },
    conga: function (t, pf, df) { osc("sine", 320 * pf, 210 * pf, t, 0.22 * df, 0.8); },
    bell:  function (t, pf, df) { cowbell(t, pf * 0.95, df, 0.3); }
  };


  /* Kits potentes (capas + saturación): propuestas sintetizadas, no son sonidos de equipos originales */
  KITS.kebm = {
    kick:  function (t, pf, df) { oscS("sine", 210 * pf, 46 * pf, t, 0.38 * df, 1.0, satCurve(3)); oscS("triangle", 95 * pf, 48 * pf, t, 0.16 * df, 0.5, satCurve(2)); noiseS(t, 0.012, 0.45, "highpass", 2200, 0.7, satCurve(2)); osc("sine", 58 * pf, 0, t, 0.5 * df, 0.55); },
    snare: function (t, pf, df) { noiseG(t, 0.17 * df, 0.7, "bandpass", 1900 * pf, 0.6, satCurve(4)); noiseG(t, 0.17 * df, 0.35, "highpass", 6500, 0.7, satCurve(2)); oscS("triangle", 210 * pf, 140 * pf, t, 0.1 * df, 0.6, satCurve(3)); },
    hat:   function (t, pf, df) { metal(t, 0.04 * df, 0.22, pf * 1.2); noiseS(t, 0.035 * df, 0.2, "highpass", 9000 * pf, 0.7); },
    ohat:  function (t, pf, df) { metal(t, 0.22 * df, 0.2, pf * 1.2); noiseS(t, 0.2 * df, 0.16, "highpass", 8500 * pf, 0.7); },
    clap:  function (t, pf, df) { clapBurst(t, pf, df * 1.3); noiseG(t, 0.16 * df, 0.4, "bandpass", 1500 * pf, 0.8, satCurve(3)); },
    clave: function (t, pf, df) { partials(t, [[900 * pf, 1, 0.5], [1210 * pf, 0.8, 0.4], [2370 * pf, 0.5, 0.25], [3480 * pf, 0.3, 0.2]], 0.16 * df, 0.55, satCurve(2)); },
    conga: function (t, pf, df) { oscS("sine", 175 * pf, 90 * pf, t, 0.3 * df, 0.9, satCurve(3)); noiseS(t, 0.03, 0.25, "bandpass", 900 * pf, 1.1, satCurve(2)); },
    bell:  function (t, pf, df) { partials(t, [[520 * pf, 1, 1], [1190 * pf, 0.7, 0.8], [1760 * pf, 0.5, 0.6], [2490 * pf, 0.4, 0.45], [3340 * pf, 0.25, 0.3]], 0.55 * df, 0.45, satCurve(2)); }
  };
  KITS.kidm = {
    kick:  function (t, pf, df) { oscS("sine", 150 * pf, 42 * pf, t, 0.2 * df, 0.95, satCurve(1.5)); oscS("square", 1800 * pf, 900 * pf, t, 0.006, 0.35, satCurve(2)); noiseS(t, 0.01, 0.2, "bandpass", 4000, 1.5); osc("sine", 48 * pf, 0, t, 0.32 * df, 0.5); },
    snare: function (t, pf, df) { noiseS(t, 0.09 * df, 0.55, "bandpass", 3400 * pf, 1.0, crushCurve(24)); osc("triangle", 320 * pf, 220 * pf, t, 0.07 * df, 0.4); noiseS(t + 0.014, 0.05 * df, 0.35, "bandpass", 3400 * pf, 1.0, crushCurve(24)); },
    hat:   function (t, pf, df) { noiseS(t, 0.025 * df, 0.3, "highpass", 9500 * pf, 0.8, crushCurve(10)); },
    ohat:  function (t, pf, df) {
      [0, 0.012, 0.026, 0.045].forEach(function (o, i) { noiseS(t + o, 0.03, [0.26, 0.22, 0.18, 0.14][i], "highpass", 8000 * pf, 0.8, crushCurve(12)); });
      noiseS(t + 0.06, 0.12 * df, 0.1, "highpass", 8500 * pf, 0.8, crushCurve(12));
    },
    clap:  function (t, pf, df) { [0, 0.007, 0.019, 0.031].forEach(function (o) { noiseS(t + o, 0.012, 0.45, "bandpass", 2000 * pf, 1.3, crushCurve(16)); }); noiseS(t + 0.04, 0.08 * df, 0.3, "bandpass", 1900 * pf, 1.0, crushCurve(16)); },
    clave: function (t, pf, df) { fm(t, 2800 * pf, 1.5, 3.5, 0.06 * df, 0.6); },
    conga: function (t, pf, df) { oscS("sine", 620 * pf, 240 * pf, t, 0.09 * df, 0.8, crushCurve(32)); fm(t, 480 * pf, 1.4, 2, 0.1 * df, 0.3); },
    bell:  function (t, pf, df) { fm(t, 1760 * pf, 3.5, 4, 0.38 * df, 0.45); fm(t, 2640 * pf, 2.76, 2, 0.2 * df, 0.2); }
  };
  KITS.kdnb = {
    kick:  function (t, pf, df) { oscS("sine", 230 * pf, 52 * pf, t, 0.13 * df, 1.0, satCurve(2.5)); osc("sine", 52 * pf, 0, t, 0.38 * df, 0.8); noiseS(t, 0.008, 0.4, "highpass", 3000, 0.7, satCurve(2)); },
    snare: function (t, pf, df) { noiseS(t, 0.2 * df, 0.6, "bandpass", 2300 * pf, 0.7, satCurve(4)); noiseS(t, 0.045, 0.5, "highpass", 7000, 0.7, satCurve(3)); oscS("triangle", 240 * pf, 165 * pf, t, 0.11 * df, 0.7, satCurve(3)); oscS("sine", 420 * pf, 300 * pf, t, 0.05, 0.3); },
    hat:   function (t, pf, df) { noiseS(t, 0.028 * df, 0.3, "highpass", 9000 * pf, 0.7); metal(t, 0.02 * df, 0.08, pf * 1.3); },
    ohat:  function (t, pf, df) { noiseS(t, 0.13 * df, 0.28, "highpass", 8000 * pf, 0.7); },
    clap:  function (t, pf, df) { noiseS(t, 0.07 * df, 0.5, "bandpass", 2600 * pf, 1.0, satCurve(3)); oscS("triangle", 330 * pf, 240 * pf, t, 0.05, 0.3, satCurve(2)); },
    clave: function (t, pf, df) { oscS("square", 1650 * pf, 1500 * pf, t, 0.03 * df, 0.45, satCurve(3)); noiseS(t, 0.02, 0.3, "bandpass", 3000 * pf, 1.5); },
    conga: function (t, pf, df) { oscS("sine", 210 * pf, 115 * pf, t, 0.24 * df, 0.9, satCurve(2)); noiseS(t, 0.03, 0.2, "bandpass", 1200 * pf, 1.1); },
    bell:  function (t, pf, df) { partials(t, [[1400 * pf, 1, 1], [2150 * pf, 0.6, 0.7], [3020 * pf, 0.4, 0.5]], 0.12 * df, 0.5, satCurve(3)); }
  };

  /* Kit Peruano (propuesta sintetizada, no son muestras ni sonidos de instrumentos reales):
     bombo = cajón (tono grave), caja = cajón (golpe agudo), hi-hat cerrado = checo (sonaja), hi-hat abierto = quijada (traqueteo),
     clap = palmas, clave = cajita, conga = conga, campana = cencerro. */
  KITS.kper = {
    kick:  function (t, pf, df) { oscS("sine", 118 * pf, 70 * pf, t, 0.26 * df, 1.0, satCurve(1.6)); osc("triangle", 64 * pf, 0, t, 0.2 * df, 0.35); noiseS(t, 0.02, 0.3, "lowpass", 900, 0.8); },
    snare: function (t, pf, df) { noiseS(t, 0.11 * df, 0.6, "bandpass", 2600 * pf, 0.9); noiseS(t, 0.07 * df, 0.35, "highpass", 5200, 0.7); osc("sine", 230 * pf, 170 * pf, t, 0.07 * df, 0.35); },
    hat:   function (t, pf, df) { noise(t, 0.045 * df, 0.26, "bandpass", 6500 * pf, 1.2); },
    ohat:  function (t, pf, df) { for (var i = 0; i < 8; i++) noiseS(t + i * 0.022 * df, 0.02, 0.34 * (1 - i * 0.09), "bandpass", 3200 * pf, 2.2); osc("sine", 900 * pf, 0, t, 0.03, 0.2); },
    clap:  function (t, pf, df) { clapBurst(t, pf * 0.85, df * 1.1); },
    clave: function (t, pf, df) { partials(t, [[1180 * pf, 1, 0.5], [1830 * pf, 0.6, 0.35], [2750 * pf, 0.3, 0.2]], 0.12 * df, 0.55, satCurve(1.5)); noiseS(t, 0.012, 0.25, "bandpass", 3500 * pf, 1.5); },
    conga: function (t, pf, df) { osc("sine", 270 * pf, 175 * pf, t, 0.24 * df, 0.85); noise(t, 0.03 * df, 0.14, "bandpass", 1700 * pf, 1.2); },
    bell:  function (t, pf, df) { cowbell(t, pf * 0.9, df, 0.34); }
  };

  /* Reproduce una pista: muestra cargada o sonido del kit elegido */
  function playBass(when, note, dur, acc) {
    if (!ctx || !bass.g) return;
    var at = Math.max(when, ctx.currentTime), f = tunedFreq(note);
    var o = ctx.createOscillator(); o.type = bass.wave === "sqr" ? "square" : "sawtooth";
    var flt = ctx.createBiquadFilter(); flt.type = "lowpass"; flt.Q.value = 0.5 + bass.res * 14;
    var base = 80 * Math.pow(2, bass.cut * 5.5), peak = Math.min(12000, base * Math.pow(2, bass.env * 4 * (acc ? 1.3 : 1))), d = 0.05 + bass.dec * 0.6;
    flt.frequency.setValueAtTime(peak, at); flt.frequency.exponentialRampToValueAtTime(Math.max(40, base), at + d);
    var amp = ctx.createGain();
    amp.gain.setValueAtTime(0.0001, at); amp.gain.linearRampToValueAtTime(acc ? 1 : 0.8, at + 0.004);
    amp.gain.setValueAtTime(acc ? 1 : 0.8, at + Math.max(0.006, dur)); amp.gain.exponentialRampToValueAtTime(0.0001, at + dur + 0.06);
    if (bass.glide > 0 && bass.last != null) { o.frequency.setValueAtTime(tunedFreq(bass.last), at); o.frequency.exponentialRampToValueAtTime(f, at + 0.01 + bass.glide * 0.12); }
    else o.frequency.setValueAtTime(f, at);
    bass.last = note;
    o.connect(flt); flt.connect(amp); amp.connect(bass.g);
    o.start(at); o.stop(at + dur + 0.1);
    if (bass.wave === "sub") {
      var o2 = ctx.createOscillator(), g2 = ctx.createGain(); o2.type = "sine"; o2.frequency.setValueAtTime(f / 2, at); g2.gain.value = 0.9;
      o2.connect(g2); g2.connect(amp); o2.start(at); o2.stop(at + dur + 0.1);
    }
  }
  function fireBass(when, step, cyc) {
    var st = bass.base[step]; if (!st) return;
    var note = bassNoteFor(cyc, step), dur = cycleDur() / bass.steps * 0.85;
    if (midi.local && ctx) playBass(when, note, dur, st === 2);
    sendAt([0x90 | bass.ch, note & 127, st === 2 ? 112 : 92], when);
    sendAt([0x80 | bass.ch, note & 127, 0], when + dur);
  }
  function bassFeed(limitPhase, now, lookahead) {
    /* avanza el bajo en el mismo plano de fase que las pistas */
    if (lookahead) {
      while (bass.nextK / bass.steps < sch.cycle + 1 - 1e-9 && timeAt(bass.nextK / bass.steps) < now + LOOK) {
        var when = timeAt(bass.nextK / bass.steps);
        if (when >= now - 0.02 && bass.on) fireBass(Math.max(when, now), mod(bass.nextK, bass.steps), Math.floor(bass.nextK / bass.steps));
        bass.nextK++;
      }
    } else {
      while (bass.nextK / bass.steps <= limitPhase + 1e-9) {
        if (bass.on) fireBass(now, mod(bass.nextK, bass.steps), Math.floor(bass.nextK / bass.steps));
        bass.nextK++;
      }
    }
  }
  function playTrack(t, when) {
    if (!ctx || !t.g) return;
    OUT = t.g;
    var pf = Math.pow(2, t.pitch / 12), at = Math.max(when, ctx.currentTime);
    if (t.kit === "sample" && t.buf) {
      var s = ctx.createBufferSource(), g = ctx.createGain(), dur = t.buf.duration / pf, cut = dur;
      s.buffer = t.rev ? t.bufRev : t.buf; s.playbackRate.value = pf;
      s.connect(g); g.connect(OUT);
      g.gain.setValueAtTime(1, at);
      if (t.dec < 1) {
        cut = Math.max(0.03, dur * t.dec);
        g.gain.setValueAtTime(1, at + cut * 0.6);
        g.gain.linearRampToValueAtTime(0.0001, at + cut);
      }
      s.start(at); s.stop(at + cut + 0.02);
    } else {
      (KITS[t.kit] || KITS.base)[t.snd](at, pf, t.dec);
    }
  }

  /* ---------- MIDI ---------- */
  var midi = { access: null, out: null, inp: null, ch: 9, vel: 100, clockOut: true, local: true };
  var clockK = 0;

  function sendAt(bytes, audioTime) {
    if (!midi.out) return;
    var ts = performance.now() + (audioTime - (ctx ? ctx.currentTime : 0)) * 1000;
    try { midi.out.send(bytes, ts); } catch (e) { /* puerto desconectado */ }
  }
  var mon = { out: 0, inn: 0 };
  function showMon() { var m = $("midiMon"); if (m) m.textContent = tr("Enviado: {0} · Recibido: {1}", mon.out, mon.inn); }
  function noteOut(t, when) {
    if (!midi.out) return;
    var ch = t.ch == null ? midi.ch : t.ch;
    sendAt([0x90 | ch, t.note, midi.vel], when);
    sendAt([0x80 | ch, t.note, 0], when + 0.09);
    mon.out++; showMon();
  }
  function allNotesOff() {
    if (!midi.out) return;
    var used = [midi.ch, bass.ch, arp.ch];
    state.tracks.forEach(function (t) { if (t.ch != null && used.indexOf(t.ch) < 0) used.push(t.ch); });
    try { used.forEach(function (c) { midi.out.send([0xB0 | c, 123, 0]); }); } catch (e) { /* ignorar */ }
  }

  /* ---------- Patrones y arreglo ---------- */
  function snap() { return state.tracks.map(function (t) { return { steps: t.steps, base: t.base.slice(), rot: t.rot }; }); }
  function cloneSnap(p) { return p.map(function (d) { return { steps: d.steps, base: d.base.slice(), rot: d.rot }; }); }
  function loadPattern(i) {
    state.patterns[state.cur] = snap();
    var p = state.patterns[i];
    state.tracks.forEach(function (t, k) { t.steps = p[k].steps; t.base = p[k].base.slice(); t.rot = p[k].rot; });
    state.cur = i;
  }
  function hasContent(i) {
    if (i === state.cur) return state.tracks.some(function (t) { return count(t) > 0; });
    return state.patterns[i].some(function (d) { return d.base.some(function (v) { return v; }); });
  }
  function songPos(c) {
    var total = 0;
    state.song.forEach(function (b) { total += b.reps; });
    var m = c % total;
    for (var i = 0; i < state.song.length; i++) {
      if (m < state.song[i].reps) return { block: i, rep: m, pat: state.song[i].pat };
      m -= state.song[i].reps;
    }
    return null;
  }
  function enterCycle(c) {
    sch.cycle = c; sch.pos = null;
    var idx;
    if (state.mode === "song" && state.song.length) { sch.pos = songPos(c); idx = sch.pos.pat; }
    else { idx = state.queued != null ? state.queued : state.cur; }
    state.queued = null;
    var changed = idx !== state.cur;
    if (changed) { loadPattern(idx); syncAll(); }
    state.tracks.forEach(function (t) { t.nextK = c * t.steps; });
    bass.nextK = c * bass.steps; arp.nextK = c * arp.steps; showBassInfo(); genEvolve(c);
    updateSongStatus();
  }

  /* ---------- Disparo y planificador por fase ---------- */
  var anchor = { t0: 0, p0: 0 };
  var ext = { ticks: 0 };
  var LOOK = 0.25, timer = null, tickWorker = null, events = [], hits = TRACKS.map(function () { return {}; });
  function cycleDur() { return 60 / state.bpm * state.beats; }
  function phaseAt(t) { return anchor.p0 + (t - anchor.t0) / cycleDur(); }
  function timeAt(p) { return anchor.t0 + (p - anchor.p0) * cycleDur(); }
  function curPhase(now) { return state.sync === "ext" ? ext.ticks / (24 * state.beats) : phaseAt(now); }
  function reanchor() { if (!ctx || !state.playing || state.sync !== "int") return; var n = ctx.currentTime; anchor.p0 = phaseAt(n); anchor.t0 = n; }
  function resyncTrack(i) {
    if (!ctx || !state.playing) return;
    var t = state.tracks[i];
    t.nextK = Math.ceil(curPhase(ctx.currentTime + 0.01) * t.steps);
  }
  function resyncClock() { if (ctx && state.playing && state.sync === "int") clockK = lfoK = Math.ceil(phaseAt(ctx.currentTime + 0.01) * 24 * state.beats); }

  function fire(t, ti, when, step) {
    if (!t.mute && (t.prob == null || t.prob >= 100 || Math.random() * 100 < t.prob)) {
      if (midi.local && ctx) playTrack(t, when);
      noteOut(t, when);
    }
    events.push({ time: when, ti: ti, step: step });
  }

  /* El temporizador corre en un Worker: el navegador no lo frena cuando la pestaña queda en segundo plano */
  function startTimer() {
    stopTimer();
    try {
      var src = "var t=null;onmessage=function(e){if(e.data==='start'){if(t)clearInterval(t);t=setInterval(function(){postMessage(0)},25)}else{clearInterval(t);t=null}}";
      var url = URL.createObjectURL(new Blob([src], { type: "text/javascript" }));
      tickWorker = new Worker(url);
      tickWorker.onmessage = function () { if (ctx && state.playing) tick(); };
      tickWorker.postMessage("start");
    } catch (e) { tickWorker = null; timer = setInterval(tick, 25); }
  }
  function stopTimer() {
    if (tickWorker) { tickWorker.terminate(); tickWorker = null; }
    if (timer) { clearInterval(timer); timer = null; }
  }

  function tick() {
    var now = ctx.currentTime, guard = 0;
    for (;;) {
      state.tracks.forEach(function (t, ti) {
        while (t.nextK / t.steps < sch.cycle + 1 - 1e-9 && timeAt(t.nextK / t.steps) < now + LOOK) {
          var when = timeAt(t.nextK / t.steps);
          if (when >= now - 0.02) {
            var step = mod(t.nextK, t.steps);
            if (isActive(t, step)) fire(t, ti, Math.max(when, now), step);
          }
          t.nextK++;
        }
      });
      bassFeed(0, now, true); arpFeed(0, now, true);
      if (timeAt(sch.cycle + 1) <= now + LOOK && guard++ < 4) { enterCycle(sch.cycle + 1); continue; }
      break;
    }
    if (midi.out && midi.clockOut) {
      var cpc = 24 * state.beats;
      while (timeAt(clockK / cpc) < now + LOOK) { sendAt([0xF8], timeAt(clockK / cpc)); clockK++; }
    }
    lfoFeed(now);
  }

  function setPlayUI() {
    if (state.sync === "ext") {
      ui.play.disabled = true;
      ui.play.setAttribute("aria-pressed", state.playing ? "true" : "false");
      ui.play.textContent = state.playing ? tr("● Siguiendo") : tr("Esperando Start");
    } else {
      ui.play.disabled = false;
      ui.play.setAttribute("aria-pressed", state.playing ? "true" : "false");
      ui.play.textContent = state.playing ? tr("■ Detener") : tr("▶ Tocar");
    }
  }

  function start() {
    initAudio();
    if (ctx.state === "suspended") ctx.resume();
    anchor.t0 = ctx.currentTime + 0.06; anchor.p0 = 0;
    events = []; clockK = 0; lfoK = 0; lfoReset(); state.queued = null;
    state.tracks.forEach(function (t) { t.mut = null; });
    enterCycle(0);
    state.playing = true; updateSongStatus();
    if (midi.out && midi.clockOut) sendAt([0xFA], anchor.t0);
    tick(); startTimer();
    setPlayUI();
  }
  function stop() {
    state.playing = false; stopTimer();
    if (midi.out && midi.clockOut && state.sync === "int") { try { midi.out.send([0xFC]); } catch (e) { /* ignorar */ } }
    allNotesOff();
    state.queued = null; updateSongStatus(); renderChips();
    setPlayUI();
  }

  /* Sincronía externa: el reloj MIDI de entrada (24 por negra) manda la fase */
  function onMidiMsg(e) {
    if ((e.data[0] & 0xF0) === 0x90 && e.data[2] > 0) { mon.inn++; showMon(); }
    if (state.sync !== "ext") return;
    var s = e.data[0];
    if (s === 0xF8) {
      if (!state.playing || !ctx) return;
      var phase = ext.ticks / (24 * state.beats), now = ctx.currentTime;
      while (phase >= sch.cycle + 1 - 1e-9) enterCycle(sch.cycle + 1);
      state.tracks.forEach(function (t, ti) {
        while (t.nextK / t.steps <= phase + 1e-9) {
          var step = mod(t.nextK, t.steps);
          if (isActive(t, step)) fire(t, ti, now, step);
          t.nextK++;
        }
      });
      bassFeed(phase, now, false); arpFeed(phase, now, false);
      ext.ticks++;
    } else if (s === 0xFA) {
      initAudio(); if (ctx.state === "suspended") { try { ctx.resume(); } catch (er) { /* ignorar */ } }
      ext.ticks = 0; events = []; state.queued = null;
      enterCycle(0);
      state.playing = true; setPlayUI(); updateSongStatus();
    } else if (s === 0xFB) {
      initAudio(); state.playing = true; setPlayUI();
    } else if (s === 0xFC) {
      state.playing = false; allNotesOff(); setPlayUI();
    }
  }

  /* ---------- UI ---------- */
  var $ = function (id) { return document.getElementById(id); };
  var ui = {
    play: $("play"), scene: $("scene"), bpm: $("bpm"), bpmO: $("bpmO"), beats: $("beats"), beatsO: $("beatsO"),
    vol: $("vol"), volO: $("volO"), tracks: $("tracks"), steps: $("steps"), stepsO: $("stepsO"),
    pulses: $("pulses"), pulsesO: $("pulsesO"), rot: $("rot"), rotO: $("rotO"), note: $("note"), noteO: $("noteO"),
    rand: $("rand"), clear: $("clear"), testNote: $("testNote"), edTitle: $("edTitle"),
    midiBtn: $("midiBtn"), midiStatus: $("midiStatus"), midiOut: $("midiOut"), midiIn: $("midiIn"), midiCh: $("midiCh"),
    midiVel: $("midiVel"), midiVelO: $("midiVelO"), midiClock: $("midiClock"), midiLocal: $("midiLocal"), midiSync: $("midiSync"),
    kitAll: $("kitAll"), kit: $("kit"), file: $("file"), loadBtn: $("loadBtn"), sampleName: $("sampleName"), sndTitle: $("sndTitle"),
    tvol: $("tvol"), tvolO: $("tvolO"), tpan: $("tpan"), tpanO: $("tpanO"), tpitch: $("tpitch"), tpitchO: $("tpitchO"),
    tdec: $("tdec"), tdecO: $("tdecO"), trev: $("trev"), tprobe: $("tprobe"),
    chips: $("chips"), songStatus: $("songStatus"), mode: $("mode"), songList: $("songList"), songAdd: $("songAdd"),
    songClear: $("songClear"), copyTo: $("copyTo"), copyBtn: $("copyBtn"), wipe: $("wipe"),
    smp: $("smp"), packDir: $("packDir"), packDirIn: $("packDirIn"), packFiles: $("packFiles"), packFilesIn: $("packFilesIn"),
    packList: $("packList"), packStatus: $("packStatus"), pname: $("pname"), pSave: $("pSave"), pExport: $("pExport"),
    pImportBtn: $("pImportBtn"), pImport: $("pImport"), pList: $("pList"), pLoad: $("pLoad"), pDel: $("pDel"), pStatus: $("pStatus"),
    skinSel: $("skinSel"), layoutSel: $("layoutSel"), layoutReset: $("layoutReset")
  };

  /* Ritmos del Perú.
     VERIFICADO (fuentes): compás y tempo.
       Festejo: 6/8 (Thomann, «Cajón: traditional and modern grooves»; Amaro 2010, p. 39); una pieza a 130 bpm (Elías y Wolff 2019, p. 22).
       Alcatraz: mismo ritmo que el festejo (Amaro 2010, p. 39).
       Landó: 6/4 o 12/8; 88–100 bpm en landó-danza (Elías y Wolff 2019, pp. 4 y 11); acento (floreo) antes de los tiempos 2, 4 y 6 (Thomann).
       Marinera: 3/4 (Thomann). Vals: 3/4 y polka: 4/4 (Wikipedia, «Música criolla»).
     PROPUESTO: la posición de cada golpe y el reparto entre pistas. Las fuentes consultadas traen la notación solo en imagen; ajusta lo que no coincida con tu oído.
     NO COMPROBADO: zamacueca, jarana, panalivio, oíta nomá y agrícola no se incluyen porque no se encontró compás ni patrón en fuentes. */
  var PE = "Ritmos del Perú";
  SCENES.festejo = S(PE, "Festejo", 120, { bombo: P(12, [1, 7, 10]), caja: P(12, [4, 6, 12]), campana: E(12, 7), conga: P(12, [3, 5, 9, 11]), hatC: P(12, [1, 4, 7, 10]) }, 4);
  SCENES.alcatraz = S(PE, "Alcatraz", 120, { bombo: P(12, [1, 7, 10]), caja: P(12, [4, 6, 12]), campana: E(12, 7), conga: P(12, [3, 5, 9, 11]), hatC: P(12, [1, 4, 7, 10]) }, 4);
  SCENES.lando = S(PE, "Landó", 92, { bombo: P(12, [1, 5, 9]), caja: P(12, [3, 7, 11]), campana: P(12, [1, 3, 5, 7, 9, 11]), conga: P(12, [2, 6, 10]) }, 6);
  SCENES.marinera = S(PE, "Marinera", 112, { bombo: P(12, [1, 9]), caja: P(12, [5, 11]), conga: P(12, [7]), hatC: P(12, [1, 3, 5, 7, 9, 11]) }, 3);
  SCENES.valscriollo = S(PE, "Vals criollo", 108, { bombo: P(12, [1]), caja: P(12, [5, 9]), conga: P(12, [7, 11]), hatC: P(12, [1, 5, 9]) }, 3);
  SCENES.polkacriolla = S(PE, "Polka criolla", 120, { bombo: P(16, [1, 9]), caja: P(16, [5, 13]), conga: P(16, [3, 7, 11, 15]), hatC: P(16, EIGHTH) }, 4);

  /* Escenas agrupadas por género */
  function fillScenes() {
    var cur = ui.scene.value, groups = {}, order = [];
    ui.scene.innerHTML = "";
    Object.keys(SCENES).forEach(function (k) {
      var c = SCENES[k].cat;
      if (!groups[c]) { groups[c] = document.createElement("optgroup"); groups[c].label = tr(c); order.push(c); }
      var o = document.createElement("option"); o.value = k;
      o.textContent = tr(SCENES[k].name) + " · " + SCENES[k].bpm;
      groups[c].appendChild(o);
    });
    order.forEach(function (c) { ui.scene.appendChild(groups[c]); });
    if (cur) ui.scene.value = cur;
  }
  fillScenes();

  for (var ch = 1; ch <= 16; ch++) {
    var oc = document.createElement("option"); oc.value = String(ch - 1); oc.textContent = String(ch);
    if (ch === 10) oc.selected = true;
    ui.midiCh.appendChild(oc);
  }

  /* ---------- Variaciones, fills e intros por género (PROPUESTO: reglas por familia, ajusta de oído) ---------- */
  var PNAMES = ["Principal", "Variación", "Breakdown", "Subida", "Intro", "Fill corto", "Fill largo", "Final"];
  var FAM = { rumba: "latin", son: "latin", bossa: "latin", bembe: "latin",
    breakbeat: "breaks", bigbeat: "breaks", dnb: "breaks", jungle: "breaks", garage: "breaks", boombap: "breaks", trap: "breaks", dubstep: "breaks", dembow: "breaks", dub: "breaks",
    poli: "euclid", cinquillo: "euclid", tresillo: "euclid" };
  function famOf(key) { return FAM[key] || "club"; }
  function gridOf(sc) {
    var e = {};
    TRACKS.forEach(function (t) {
      var d = sc.t[t.id] || P(16, []), a = [];
      for (var i = 0; i < d.steps; i++) a.push(d.base[mod(i - d.rot, d.steps)] ? 1 : 0);
      e[t.id] = a;
    });
    return e;
  }
  function gcopy(e) { var o = {}; Object.keys(e).forEach(function (k) { o[k] = e[k].slice(); }); return o; }
  function gidx(a, p16) { return Math.round((p16 - 1) * a.length / 16) % a.length; }
  function gadd(e, id, list) { list.forEach(function (p) { e[id][gidx(e[id], p)] = 1; }); }
  function gset(e, id, list) { e[id] = e[id].map(function () { return 0; }); gadd(e, id, list); }
  function gclr(e, ids) { ids.forEach(function (id) { e[id] = e[id].map(function () { return 0; }); }); }
  function gkeep(e, ids) { Object.keys(e).forEach(function (id) { if (ids.indexOf(id) < 0) gclr(e, [id]); }); }
  function grng(e, id, from, to, v) { e[id] = e[id].map(function (x, i) { var p = i * 16 / e[id].length + 1; return (p >= from - 1e-9 && p <= to + 1e-9) ? v : x; }); }
  function gshift(e, id, k) { var a = e[id], n = a.length; e[id] = a.map(function (_, i) { return a[mod(i - k, n)]; }); }
  var ALL16 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16], EV16 = [2, 4, 6, 8, 10, 12, 14, 16], OD8 = [1, 3, 5, 7, 9, 11, 13, 15];
  var VAR = {
    club: [
      function (e) { gadd(e, "hatC", EV16); gadd(e, "campana", [4, 12]); },
      function (e) { gkeep(e, ["hatC", "campana", "conga", "clave"]); gset(e, "hatC", [3, 7, 11, 15]); },
      function (e) { gkeep(e, ["bombo", "clap", "caja", "hatC"]); gset(e, "hatC", ALL16); gset(e, "clap", [9, 11, 13, 14, 15, 16]); },
      function (e) { gkeep(e, ["bombo", "hatC", "campana"]); },
      function (e) { grng(e, "bombo", 13, 16, 0); grng(e, "clap", 13, 16, 1); },
      function (e) { grng(e, "bombo", 10, 16, 0); grng(e, "caja", 9, 16, 1); grng(e, "clap", 13, 16, 1); },
      function (e) { gkeep(e, ["bombo", "clap", "hatO"]); gset(e, "bombo", [1]); gset(e, "clap", [1]); gset(e, "hatO", [1]); }
    ],
    breaks: [
      function (e) { gadd(e, "bombo", [7, 15]); gadd(e, "caja", [12]); gadd(e, "hatC", EV16); },
      function (e) { gkeep(e, ["bombo", "caja", "hatC", "hatO"]); gset(e, "bombo", [1]); gclr(e, ["caja"]); gset(e, "hatC", OD8); gset(e, "hatO", [16]); },
      function (e) { gadd(e, "caja", [9, 11, 13, 14, 15, 16]); gset(e, "hatC", ALL16); },
      function (e) { gkeep(e, ["hatC", "hatO", "campana", "conga", "bombo"]); gset(e, "bombo", [1]); },
      function (e) { grng(e, "bombo", 13, 16, 0); grng(e, "caja", 13, 16, 1); },
      function (e) { grng(e, "bombo", 10, 16, 0); grng(e, "caja", 9, 16, 1); },
      function (e) { gkeep(e, ["bombo", "caja", "hatO"]); gset(e, "bombo", [1]); gset(e, "caja", [1]); gset(e, "hatO", [1]); }
    ],
    latin: [
      function (e) { gadd(e, "conga", [2, 10]); gadd(e, "campana", [3, 11]); gadd(e, "hatC", [2, 6, 10, 14]); },
      function (e) { gkeep(e, ["clave", "conga"]); },
      function (e) { gadd(e, "conga", [9, 11, 13, 14, 15, 16]); gset(e, "hatC", OD8); },
      function (e) { gkeep(e, ["clave", "campana"]); },
      function (e) { grng(e, "conga", 13, 16, 1); },
      function (e) { grng(e, "conga", 9, 16, 1); gadd(e, "campana", [9, 13]); },
      function (e) { gkeep(e, ["clave", "conga", "bombo"]); gset(e, "clave", [1]); gset(e, "conga", [1]); gset(e, "bombo", [1]); }
    ],
    euclid: [
      function (e) { Object.keys(e).forEach(function (id) { if (id !== "bombo") gshift(e, id, Math.max(1, Math.round(e[id].length / 8))); }); },
      function (e) { gkeep(e, ["clave", "hatC"]); },
      function (e) { grng(e, "hatC", 1, 16, 1); gadd(e, "conga", [2, 6, 10, 14]); },
      function (e) { gkeep(e, ["clave", "hatC"]); gset(e, "hatC", [1, 9]); },
      function (e) { grng(e, "conga", 13, 16, 1); grng(e, "caja", 13, 16, 1); },
      function (e) { grng(e, "caja", 9, 16, 1); },
      function (e) { gkeep(e, ["bombo", "clave"]); gset(e, "bombo", [1]); gset(e, "clave", [1]); }
    ]
  };
  /* Orden: A principal, B variación, C breakdown, D subida, E intro, F fill corto, G fill largo, H final */
  var VORDER = [0, 1, 2, 3, 4, 5, 6];
  var SONG_AUTO = [[4, 2], [0, 4], [5, 1], [1, 4], [3, 1], [6, 1], [0, 4], [2, 2], [1, 4], [5, 1], [0, 4], [7, 1]];
  function buildSet(sc, key) {
    var base = gridOf(sc), fam = VAR[famOf(key)], out = [];
    function toSnap(e) { return TRACKS.map(function (t) { return { steps: e[t.id].length, base: e[t.id].slice(), rot: 0 }; }); }
    out.push(toSnap(base));
    var FB = [
      function (e) { gadd(e, "campana", [8, 16]); gadd(e, "conga", [4, 12]); },
      function (e) { gadd(e, "hatO", [8, 16]); gadd(e, "clave", [7, 15]); },
      function (e) { gshift(e, "hatC", 1); gadd(e, "campana", [3, 11]); },
      function (e) { gshift(e, "conga", 2); gadd(e, "hatO", [4, 12]); }
    ];
    fam.forEach(function (fn) {
      var e = gcopy(base); fn(e);
      var tries = 0, js = JSON.stringify(toSnap(e));
      while (out.some(function (o2) { return JSON.stringify(o2) === js; }) && tries < FB.length) { FB[tries++](e); js = JSON.stringify(toSnap(e)); }
      out.push(toSnap(e));
    });
    return out;
  }
  function loadScene(key) {
    var sc = SCENES[key], full = $("sceneFull") ? $("sceneFull").checked : false;
    state.bpm = sc.bpm; state.beats = sc.beats;
    if (full) {
      var set = buildSet(sc, key);
      state.patterns = set.map(cloneSnap); state.cur = 0; state.queued = null; sch.pos = null;
      state.song = SONG_AUTO.map(function (x) { return { pat: x[0], reps: x[1] }; });
      state.patNames = PNAMES.slice();
      state.tracks.forEach(function (t, i) { var d = state.patterns[0][i]; t.steps = d.steps; t.base = d.base.slice(); t.rot = 0; t.mute = false; resyncTrack(i); });
      reanchor(); resyncClock(); syncAll(); renderSong(); updateSongStatus();
      setPStatus(tr("Género cargado: A–H con variaciones y arreglo (Intro → Principal → Fill → Variación…). Pásalo a modo Canción para oírlo completo."), "ok");
      return;
    }
    state.tracks.forEach(function (t, i) {
      var d = sc.t[t.id] || P(16, []);
      t.steps = d.steps; t.base = d.base.slice(); t.rot = d.rot; t.mute = false;
      resyncTrack(i);
    });
    reanchor(); resyncClock();
    syncAll();
  }

  function renderTracks() {
    ui.tracks.innerHTML = "";
    state.tracks.forEach(function (t, i) {
      var el = document.createElement("div");
      el.className = "track" + (t.mute ? " muted" : "");
      el.style.setProperty("--tc", t.color);
      el.setAttribute("aria-current", i === state.sel ? "true" : "false");
      el.innerHTML = '<span class="dot"></span><span class="nm"></span><span class="info"></span><button type="button" class="mute"></button>';
      el.querySelector(".nm").textContent = tr(t.name);
      el.querySelector(".info").textContent = "E(" + count(t) + "," + t.steps + ")" + (t.rot ? " +" + t.rot : "");
      var m = el.querySelector(".mute");
      m.textContent = t.mute ? tr("MUDO") : tr("SON");
      m.setAttribute("aria-pressed", t.mute ? "true" : "false");
      m.setAttribute("aria-label", tr("Silenciar {0}", tr(t.name)));
      m.addEventListener("click", function (e) { e.stopPropagation(); t.mute = !t.mute; renderTracks(); });
      el.addEventListener("click", function () { state.sel = i; syncAll(); });
      ui.tracks.appendChild(el);
    });
  }

  function syncEditor() {
    var t = state.tracks[state.sel];
    ui.edTitle.textContent = tr("Editar · {0}", tr(t.name));
    ui.steps.value = t.steps; ui.stepsO.textContent = t.steps;
    ui.pulses.max = t.steps; ui.pulses.value = count(t); ui.pulsesO.textContent = count(t);
    ui.rot.max = t.steps - 1; ui.rot.value = t.rot; ui.rotO.textContent = t.rot;
    ui.note.value = t.note; ui.noteO.textContent = t.note;
    genSyncEditor(t);
    ui.sndTitle.textContent = tr("Sonido · {0}", tr(t.name));
    ui.kit.querySelector('option[value="sample"]').disabled = !t.buf;
    ui.kit.value = t.kit;
    ui.sampleName.textContent = t.buf ? t.sampleName : tr("Sin muestra");
    ui.tvol.value = Math.round(t.vol * 100); ui.tvolO.textContent = Math.round(t.vol * 100);
    ui.tpan.value = Math.round(t.panv * 100); ui.tpanO.textContent = Math.round(t.panv * 100);
    ui.tpitch.value = t.pitch; ui.tpitchO.textContent = t.pitch;
    ui.tdec.value = Math.round(t.dec * 100); ui.tdecO.textContent = Math.round(t.dec * 100);
    ui.trev.checked = t.rev;
    renderSmpSelect();
  }
  function syncTransport() {
    ui.bpm.value = state.bpm; ui.bpmO.textContent = state.bpm;
    ui.beats.value = state.beats; ui.beatsO.textContent = state.beats;
    ui.vol.value = Math.round(state.vol * 100); ui.volO.textContent = Math.round(state.vol * 100);
  }
  function syncAll() { renderTracks(); syncEditor(); syncTransport(); renderChips(); }

  ui.play.addEventListener("click", function () { state.playing ? stop() : start(); });
  ui.scene.addEventListener("change", function () { if (ui.scene.value) loadScene(ui.scene.value); });
  ui.bpm.addEventListener("input", function () { state.bpm = +ui.bpm.value; ui.bpmO.textContent = state.bpm; reanchor(); });
  ui.beats.addEventListener("input", function () { reanchor(); state.beats = +ui.beats.value; ui.beatsO.textContent = state.beats; reanchor(); resyncClock(); });
  ui.vol.addEventListener("input", function () { state.vol = +ui.vol.value / 100; ui.volO.textContent = ui.vol.value; if (master) master.gain.value = state.vol; });

  ui.steps.addEventListener("input", function () {
    var t = state.tracks[state.sel], n = +ui.steps.value, k = Math.min(count(t), n);
    t.steps = n; t.base = euclid(n, k); t.rot = Math.min(t.rot, n - 1);
    resyncTrack(state.sel); syncEditor(); renderTracks();
  });
  ui.pulses.addEventListener("input", function () {
    var t = state.tracks[state.sel];
    t.base = euclid(t.steps, +ui.pulses.value); syncEditor(); renderTracks();
  });
  ui.rot.addEventListener("input", function () {
    var t = state.tracks[state.sel]; t.rot = +ui.rot.value; syncEditor(); renderTracks();
  });
  ui.note.addEventListener("input", function () {
    var t = state.tracks[state.sel]; t.note = +ui.note.value; ui.noteO.textContent = t.note;
  });
  ui.rand.addEventListener("click", function () {
    var t = state.tracks[state.sel], k = Math.max(1, Math.round(t.steps * (0.2 + Math.random() * 0.4)));
    t.base = euclid(t.steps, k); t.rot = Math.floor(Math.random() * t.steps); syncEditor(); renderTracks();
  });
  ui.clear.addEventListener("click", function () {
    var t = state.tracks[state.sel]; t.base = euclid(t.steps, 0); syncEditor(); renderTracks();
  });
  ui.testNote.addEventListener("click", function () {
    var t = state.tracks[state.sel];
    if (!midi.out) { setStatus(tr("Elige un puerto de salida MIDI para probar la nota."), "err"); return; }
    try {
      midi.out.send([0x90 | midi.ch, t.note, midi.vel]);
      setTimeout(function () { try { midi.out.send([0x80 | midi.ch, t.note, 0]); } catch (e) { /* ignorar */ } }, 120);
    } catch (e) { setStatus(tr("No se pudo enviar al puerto elegido."), "err"); }
  });
  window.addEventListener("keydown", function (e) {
    if (e.code === "Space" && state.sync === "int" && !/^(INPUT|SELECT|BUTTON|TEXTAREA)$/.test(document.activeElement.tagName)) {
      e.preventDefault(); state.playing ? stop() : start();
    }
  });

  /* ---------- Patrones y arreglo: interfaz ---------- */
  function renderChips() {
    var lg = $("patLegend");
    if (lg) lg.textContent = state.patNames ? state.patNames.map(function (n, i) { return LETTERS[i] + " " + tr(n); }).join(" · ") : "";
    ui.chips.innerHTML = "";
    for (var i = 0; i < 8; i++) {
      (function (i) {
        var b = document.createElement("button");
        b.type = "button";
        b.className = "chip" + (i === state.cur ? " cur" : "") + (state.queued === i ? " queued" : "") + (hasContent(i) ? "" : " empty");
        b.textContent = LETTERS[i];
        b.setAttribute("aria-label", tr("Patrón {0}", LETTERS[i]) + (state.patNames ? " · " + tr(state.patNames[i]) : ""));
        if (state.patNames) b.title = tr(state.patNames[i]);
        b.setAttribute("aria-pressed", i === state.cur ? "true" : "false");
        b.addEventListener("click", function () { pickPattern(i); });
        ui.chips.appendChild(b);
      })(i);
    }
  }
  function pickPattern(i) {
    if (state.playing && state.mode === "song") return;
    if (state.playing) {
      state.queued = i === state.cur ? null : i;
      renderChips(); updateSongStatus();
    } else {
      if (i !== state.cur) loadPattern(i);
      syncAll(); updateSongStatus();
    }
  }
  function updateSongStatus() {
    var txt, bl = sch.pos ? state.song[sch.pos.block] : null;
    if (!state.playing) txt = tr("Detenido · patrón {0}", LETTERS[state.cur]);
    else if (state.mode === "song" && sch.pos && bl) txt = tr("Vuelta {0} · sección {1} ({2}, {3}/{4})", sch.cycle + 1, sch.pos.block + 1, LETTERS[sch.pos.pat], sch.pos.rep + 1, bl.reps);
    else txt = tr("Vuelta {0} · patrón {1}", sch.cycle + 1, LETTERS[state.cur] + (state.queued != null ? " → " + LETTERS[state.queued] : ""));
    ui.songStatus.textContent = txt;
    $("curPat").textContent = LETTERS[state.cur];
    renderSong();
  }
  var songSel = -1, songDragFrom = -1;
  function patColor(i) { return "hsl(" + (i * 45 + 8) + ",62%,55%)"; }
  function renderSong() {
    if (songDragFrom >= 0) return;
    var L = ui.songList; L.innerHTML = "";
    if (songSel >= state.song.length) songSel = state.song.length - 1;
    state.song.forEach(function (bk, bi) {
      var now = state.playing && state.mode === "song" && sch.pos && sch.pos.block === bi;
      var el = document.createElement("button");
      el.type = "button"; el.draggable = true;
      el.className = "sblock" + (now ? " now" : "") + (bi === songSel ? " sel" : "");
      el.style.setProperty("--c", patColor(bk.pat));
      el.style.flex = "0 0 " + Math.max(52, Math.min(220, 26 + bk.reps * 26)) + "px";
      var ticks = "", shown = Math.min(bk.reps, 16);
      for (var r = 0; r < shown; r++) ticks += '<i class="' + (now && sch.pos.rep === r ? "on" : "") + '"></i>';
      el.innerHTML = '<span class="sn"></span><span class="sl"></span><span class="sr"></span><span class="ticks">' + ticks + '</span>';
      el.querySelector(".sn").textContent = String(bi + 1);
      el.querySelector(".sl").textContent = LETTERS[bk.pat];
      el.querySelector(".sr").textContent = "×" + bk.reps;
      el.setAttribute("aria-label", tr("Sección") + " " + (bi + 1) + ": " + LETTERS[bk.pat] + " ×" + bk.reps);
      if (state.patNames) el.title = tr(state.patNames[bk.pat]);
      el.addEventListener("click", function () { songSel = (songSel === bi ? -1 : bi); renderSong(); });
      el.addEventListener("dragstart", function (e) { songDragFrom = bi; try { e.dataTransfer.setData("text/plain", String(bi)); e.dataTransfer.effectAllowed = "move"; } catch (x) { /* nada */ } });
      el.addEventListener("dragover", function (e) { if (songDragFrom >= 0) { e.preventDefault(); el.classList.add("over"); } });
      el.addEventListener("dragleave", function () { el.classList.remove("over"); });
      el.addEventListener("drop", function (e) {
        e.preventDefault();
        var f = songDragFrom; songDragFrom = -1;
        if (f >= 0 && f !== bi) { var mv = state.song.splice(f, 1)[0]; state.song.splice(bi, 0, mv); songSel = bi; if (state.mode === "song") sch.pos = null; }
        renderSong();
      });
      el.addEventListener("dragend", function () { songDragFrom = -1; renderSong(); });
      L.appendChild(el);
    });
    var add = document.createElement("button");
    add.type = "button"; add.className = "sbadd"; add.textContent = "+"; add.setAttribute("aria-label", tr("+ Sección"));
    add.addEventListener("click", function () { state.song.push({ pat: state.cur, reps: 1 }); songSel = state.song.length - 1; renderSong(); });
    L.appendChild(add);
    L.classList.toggle("off", state.mode !== "song");
    renderSongEdit();
    $("songHint").textContent = state.mode === "song" ? "" : tr("Ahora estás en modo Bucle: la lista no suena. Cambia a Canción para usarla.");
    var tot = 0; state.song.forEach(function (b2) { tot += b2.reps; });
    $("songSum").textContent = state.song.length ? tr("Resumen: {0} · {1} vueltas · {2} s", state.song.map(function (b2) { return LETTERS[b2.pat] + "×" + b2.reps; }).join(" → "), tot, (tot * cycleDur()).toFixed(1)) : tr("La lista está vacía. Añade una sección con + Sección.");
  }
  function renderSongEdit() {
    var E = $("songEdit"), bk = state.song[songSel];
    if (!bk) { E.hidden = true; return; }
    E.hidden = false;
    $("songEditT").textContent = tr("Sección") + " " + (songSel + 1);
    $("sbReps").textContent = "×" + bk.reps;
    var P = $("songEditPats"); P.innerHTML = "";
    for (var i = 0; i < 8; i++) {
      (function (i) {
        var b = document.createElement("button"); b.type = "button"; b.textContent = LETTERS[i];
        b.style.setProperty("--c", patColor(i)); b.className = i === bk.pat ? "on" : "";
        b.setAttribute("aria-label", tr("Patrón {0}", LETTERS[i]));
        b.addEventListener("click", function () { bk.pat = i; renderSong(); });
        P.appendChild(b);
      })(i);
    }
  }
  function buildSongPal() {
    var pal = $("songPal");
    for (var i = 0; i < 8; i++) {
      (function (i) {
        var b = document.createElement("button"); b.type = "button"; b.textContent = LETTERS[i];
        b.style.setProperty("--c", patColor(i)); b.setAttribute("aria-label", tr("Patrón {0}", LETTERS[i]));
        b.addEventListener("click", function () { state.song.push({ pat: i, reps: 1 }); songSel = state.song.length - 1; renderSong(); });
        pal.appendChild(b);
      })(i);
    }
  }
  buildSongPal();
  $("sbDec").addEventListener("click", function () { var b = state.song[songSel]; if (b) { b.reps = Math.max(1, b.reps - 1); renderSong(); } });
  $("sbInc").addEventListener("click", function () { var b = state.song[songSel]; if (b) { b.reps = Math.min(64, b.reps + 1); renderSong(); } });
  $("sbLeft").addEventListener("click", function () { if (songSel > 0) { var m = state.song.splice(songSel, 1)[0]; state.song.splice(--songSel, 0, m); if (state.mode === "song") sch.pos = null; renderSong(); } });
  $("sbRight").addEventListener("click", function () { if (songSel >= 0 && songSel < state.song.length - 1) { var m = state.song.splice(songSel, 1)[0]; state.song.splice(++songSel, 0, m); if (state.mode === "song") sch.pos = null; renderSong(); } });
  $("sbDup").addEventListener("click", function () { var b = state.song[songSel]; if (b) { state.song.splice(songSel + 1, 0, { pat: b.pat, reps: b.reps }); songSel++; renderSong(); } });
  $("sbDel").addEventListener("click", function () { if (state.song[songSel]) { state.song.splice(songSel, 1); songSel = Math.min(songSel, state.song.length - 1); if (state.mode === "song") sch.pos = null; renderSong(); } });
  function fillCopyTo() {
    var cur = ui.copyTo.value || "1"; ui.copyTo.innerHTML = "";
    for (var ci = 0; ci < 8; ci++) { var co = document.createElement("option"); co.value = String(ci); co.textContent = tr("Patrón {0}", LETTERS[ci]); ui.copyTo.appendChild(co); }
    ui.copyTo.value = cur;
  }
  fillCopyTo();
  ui.mode.addEventListener("change", function () { state.mode = ui.mode.value; if (state.mode === "loop") sch.pos = null; updateSongStatus(); });
  ui.songAdd.addEventListener("click", function () { state.song.push({ pat: state.cur, reps: 1 }); songSel = state.song.length - 1; renderSong(); });
  ui.songClear.addEventListener("click", function () { state.song = []; songSel = -1; sch.pos = null; renderSong(); });
  ui.copyBtn.addEventListener("click", function () {
    var d = +ui.copyTo.value;
    if (d === state.cur) return;
    state.patterns[state.cur] = snap();
    state.patterns[d] = cloneSnap(state.patterns[state.cur]);
    renderChips();
  });
  ui.wipe.addEventListener("click", function () {
    state.tracks.forEach(function (t) { t.base = euclid(t.steps, 0); });
    syncAll();
  });

  /* ---------- Sonido por pista ---------- */
  /* ---------- Biblioteca de muestras y packs ---------- */
  var FW = "{{N}}";
  var lib = [], libByKey = {};
  var AUDIO_RE = /\.(wav|wave|mp3|ogg|oga|flac|aif|aiff|m4a|aac|mpeg|mpga)$/i;
  var idb = null;

  function idbOpen() {
    return new Promise(function (res) {
      try {
        var r = indexedDB.open("clave-circular", 1);
        r.onupgradeneeded = function () { r.result.createObjectStore("samples", { keyPath: "key" }); };
        r.onsuccess = function () { idb = r.result; res(idb); };
        r.onerror = function () { res(null); };
      } catch (e) { res(null); }
    });
  }
  function idbPut(items) {
    if (!idb) return;
    try {
      var st = idb.transaction("samples", "readwrite").objectStore("samples");
      items.forEach(function (i) { st.put({ key: i.key, pack: i.pack, name: i.name, blob: i.blob }); });
    } catch (e) { /* sin persistencia */ }
  }
  function idbDelPack(pack) {
    if (!idb) return;
    try {
      var st = idb.transaction("samples", "readwrite").objectStore("samples");
      st.openCursor().onsuccess = function (e) {
        var c = e.target.result;
        if (c) { if (c.value.pack === pack) c.delete(); c.continue(); }
      };
    } catch (e) { /* ignorar */ }
  }
  function idbLoad() {
    return new Promise(function (res) {
      if (!idb) { res([]); return; }
      var out = [];
      try {
        var req = idb.transaction("samples").objectStore("samples").openCursor();
        req.onsuccess = function (e) { var c = e.target.result; if (c) { out.push(c.value); c.continue(); } else res(out); };
        req.onerror = function () { res(out); };
      } catch (e) { res(out); }
    });
  }

  function reverseBuf(buf) {
    var rev = ctx.createBuffer(buf.numberOfChannels, buf.length, buf.sampleRate);
    for (var c = 0; c < buf.numberOfChannels; c++) {
      var src = buf.getChannelData(c), dst = rev.getChannelData(c);
      for (var j = 0, n = src.length; j < n; j++) dst[j] = src[n - 1 - j];
    }
    return rev;
  }
  function ensureBuf(s) {
    if (s.buf) return Promise.resolve(s);
    initAudio(); if (ctx.state === "suspended") ctx.resume();
    return s.blob.arrayBuffer().then(function (ab) { return ctx.decodeAudioData(ab); }).then(function (buf) {
      s.buf = buf; s.bufRev = reverseBuf(buf); return s;
    });
  }
  function setTrackSample(t, s) {
    t.buf = s.buf; t.bufRev = s.bufRev; t.sampleName = s.name; t.sampleKey = s.key; t.kit = "sample";
  }

  function addToLib(items, persist) {
    var added = [];
    items.forEach(function (it) {
      var key = it.pack + "/" + it.name, ex = libByKey[key];
      if (ex) { ex.blob = it.blob; ex.buf = null; ex.bufRev = null; added.push(ex); return; }
      var s = { key: key, pack: it.pack, name: it.name, blob: it.blob, buf: null, bufRev: null };
      lib.push(s); libByKey[key] = s; added.push(s);
    });
    if (persist) idbPut(added);
    renderPacks(); renderSmpSelect(); renderKitAll();
    return added;
  }
  function itemsFrom(entries, defaultPack) {
    var out = [];
    entries.forEach(function (e) {
      if (!AUDIO_RE.test(e.file.name) || e.file.size > 40e6) return;
      var parts = e.path.split("/").filter(Boolean);
      if (parts.length > 1) out.push({ pack: parts[0], name: parts.slice(1).join("/"), blob: e.file });
      else out.push({ pack: defaultPack, name: e.file.name, blob: e.file });
    });
    return out;
  }
  function entriesFromInput(files) {
    return Array.prototype.map.call(files, function (f) { return { file: f, path: f.webkitRelativePath || f.name }; });
  }
  function setPackStatus(msg, kind) { ui.packStatus.textContent = msg; ui.packStatus.className = "status" + (kind ? " " + kind : ""); }

  /* Deduce a qué pista pertenece una muestra a partir del nombre (y de su carpeta) */
  function guessTrack(name) {
    var w = " " + name.toLowerCase().replace(/\.[a-z0-9]+$/, "").replace(/[\/_\-\.\(\)\[\]]+/g, " ").replace(/\s+/g, " ") + " ";
    function has(re) { return re.test(w); }
    if (has(/ (oh|ohh|ohat|ohats) /) || has(/open ?(hi ?)?hats?/) || has(/hats? open/) || has(/open ?hh/) || (has(/ open /) && has(/ (hat|hats|hh|hihat) /))) return "hatO";
    if (has(/hi ?hats?/) || has(/ (hat|hats|hh|chh|ch|closed) /) || has(/hat\d/)) return "hatC";
    if (has(/kick|bombo|bass ?drum/) || has(/ (bd|bd\d+) /)) return "bombo";
    if (has(/snare|caja/) || has(/ (sd|sn|snr|sd\d+) /)) return "caja";
    if (has(/clap|palmas?/) || has(/ (cp|cp\d+) /)) return "clap";
    if (has(/conga|bongo|tumba|quinto|timbal/) || has(/ (tom|tom\d+|toms) /)) return "conga";
    if (has(/cowbell|campana/) || has(/ (cb|bell|bells) /)) return "campana";
    if (has(/clave|woodblock|wood block/) || has(/ (rim|rims|rimshot|stick|block|click) /)) return "clave";
    return null;
  }

  function applyPack(pack) {
    var cands = lib.filter(function (s) { return s.pack === pack; }).sort(function (a, b) { return a.name.localeCompare(b.name); });
    var pick = {};
    cands.forEach(function (s) { var id = guessTrack(s.name); if (id && !pick[id]) pick[id] = s; });
    var jobs = [], done = [], miss = [];
    state.tracks.forEach(function (t) {
      var s = pick[t.id];
      if (s) { jobs.push(ensureBuf(s).then(function () { setTrackSample(t, s); })); done.push(t.name + " ← " + s.name); }
      else miss.push(t.name);
    });
    if (!done.length) { setPackStatus(tr("Pack «{0}»: no reconocí nombres de instrumentos (kick, snare, hat, clap…). Asigna a mano con el selector Muestra de cada pista.", pack), "err"); return; }
    setPackStatus(tr("Decodificando pack «{0}»…", pack));
    Promise.all(jobs).then(function () {
      syncAll();
      setPackStatus(miss.length ? tr("Pack «{0}»: {1} pista(s) asignada(s). Sin muestra: {2}.", pack, done.length, miss.map(tr).join(", ")) : tr("Pack «{0}»: {1} pista(s) asignada(s).", pack, done.length), "ok");
    }).catch(function () { setPackStatus(tr("No se pudo decodificar alguna muestra del pack «{0}».", pack), "err"); });
  }
  function removePack(pack) {
    state.tracks.forEach(function (t) {
      if (t.sampleKey && libByKey[t.sampleKey] && libByKey[t.sampleKey].pack === pack) {
        t.sampleKey = null; t.buf = null; t.bufRev = null; t.sampleName = ""; if (t.kit === "sample") t.kit = "base";
      }
    });
    lib = lib.filter(function (s) { if (s.pack === pack) { delete libByKey[s.key]; return false; } return true; });
    idbDelPack(pack);
    renderPacks(); renderSmpSelect(); renderKitAll(); syncAll();
    setPackStatus(tr("Pack «{0}» quitado.", pack));
  }
  function loadPackFromEntries(entries, defaultPack, applyAfter) {
    var items = itemsFrom(entries, defaultPack);
    if (!items.length) { setPackStatus(tr("No encontré archivos de audio (wav, mp3, ogg, flac, aiff)."), "err"); return; }
    var added = addToLib(items, true), seen = {}, names = [];
    added.forEach(function (s) { if (!seen[s.pack]) { seen[s.pack] = 1; names.push(s.pack); } });
    setPackStatus(tr("Cargados {0} archivo(s) en: {1}.", added.length, names.map(tr).join(", ")), "ok");
    if (applyAfter && names.length) applyPack(names[0]);
  }

  function renderPacks() {
    ui.packList.innerHTML = "";
    var packs = {};
    lib.forEach(function (s) { (packs[s.pack] = packs[s.pack] || []).push(s); });
    Object.keys(packs).sort().forEach(function (p) {
      var row = document.createElement("div"); row.className = "packrow";
      row.innerHTML = '<span class="pn"></span><button type="button" class="pa"></button><button type="button" class="pd" aria-label="' + tr("Quitar pack") + '">✕</button>';
      row.querySelector(".pa").textContent = tr("Aplicar");
      row.querySelector(".pn").textContent = tr(p) + " · " + packs[p].length;
      row.querySelector(".pa").addEventListener("click", function () { applyPack(p); });
      row.querySelector(".pd").addEventListener("click", function () { removePack(p); });
      ui.packList.appendChild(row);
    });
    if (!lib.length) setPackStatus(tr("Sin packs cargados."));
  }
  function renderKitAll() {
    var cur = ui.kitAll.value;
    ui.kitAll.innerHTML = "";
    [["base", "Base (sintético)"], ["k808", "808"], ["k909", "909"], ["k707", "707"], ["k606", "606"], ["linn", "LinnDrum"], ["cr78", "CR-78"], ["seco", "Seco"], ["kebm", "EBM potente"], ["kidm", "IDM glitch"], ["kdnb", "Drill & bass"], ["kper", "Peruano"]].forEach(function (k) {
      var o = document.createElement("option"); o.value = k[0]; o.textContent = tr(k[1]); ui.kitAll.appendChild(o);
    });
    var seen = {};
    lib.forEach(function (s) {
      if (seen[s.pack]) return; seen[s.pack] = 1;
      var o = document.createElement("option"); o.value = "pack:" + s.pack; o.textContent = tr("Pack · {0}", tr(s.pack)); ui.kitAll.appendChild(o);
    });
    if (cur && ui.kitAll.querySelector('option[value="' + cur.replace(/"/g, '\\"') + '"]')) ui.kitAll.value = cur;
  }
  function renderSmpSelect() {
    var t = state.tracks[state.sel], cur = t.sampleKey || "";
    ui.smp.innerHTML = "";
    var o0 = document.createElement("option"); o0.value = ""; o0.textContent = lib.length ? tr("Sin muestra (usar kit)") : tr("Sin muestras cargadas"); ui.smp.appendChild(o0);
    var groups = {};
    lib.forEach(function (s) {
      var g = groups[s.pack];
      if (!g) { g = groups[s.pack] = document.createElement("optgroup"); g.label = tr(s.pack); ui.smp.appendChild(g); }
      var o = document.createElement("option"); o.value = s.key; o.textContent = s.name; g.appendChild(o);
    });
    ui.smp.value = libByKey[cur] ? cur : "";
  }

  /* Una muestra suelta: se agrega a la biblioteca (pack «Sueltas») y se asigna a la pista */
  function loadFile(i, file) {
    if (!file) return;
    var items = itemsFrom([{ file: file, path: file.name }], "Sueltas");
    if (!items.length) { ui.sampleName.textContent = tr("Formato no reconocido: {0}", file.name); return; }
    var s = addToLib(items, true)[0];
    ui.sampleName.textContent = tr("Cargando {0}…", file.name);
    ensureBuf(s).then(function () { setTrackSample(state.tracks[i], s); state.sel = i; syncAll(); })
      .catch(function () { ui.sampleName.textContent = tr("No se pudo leer {0}", file.name); });
  }

  ui.packDir.addEventListener("click", function () { ui.packDirIn.click(); });
  ui.packFiles.addEventListener("click", function () { ui.packFilesIn.click(); });
  ui.packDirIn.addEventListener("change", function () {
    var e = entriesFromInput(ui.packDirIn.files); ui.packDirIn.value = "";
    loadPackFromEntries(e, "Pack", true);
  });
  ui.packFilesIn.addEventListener("change", function () {
    var e = entriesFromInput(ui.packFilesIn.files); ui.packFilesIn.value = "";
    loadPackFromEntries(e, "Sueltas", e.length > 1);
  });
  ui.smp.addEventListener("change", function () {
    var t = state.tracks[state.sel];
    if (!ui.smp.value) {
      t.sampleKey = null; t.buf = null; t.bufRev = null; t.sampleName = "";
      if (t.kit === "sample") t.kit = "base";
      syncEditor(); renderTracks(); return;
    }
    var s = libByKey[ui.smp.value];
    ensureBuf(s).then(function () {
      setTrackSample(t, s); syncEditor(); renderTracks(); playTrack(t, ctx.currentTime);
    }).catch(function () { ui.sampleName.textContent = tr("No se pudo decodificar {0}", s.name); });
  });
  ui.kitAll.addEventListener("change", function () {
    var v = ui.kitAll.value;
    if (v.indexOf("pack:") === 0) { applyPack(v.slice(5)); return; }
    state.tracks.forEach(function (t) { t.kit = v; });
    syncEditor();
  });
  ui.kit.addEventListener("change", function () {
    var t = state.tracks[state.sel];
    if (ui.kit.value === "sample" && !t.buf) { ui.kit.value = t.kit; return; }
    t.kit = ui.kit.value;
  });
  ui.loadBtn.addEventListener("click", function () { ui.file.click(); });
  ui.file.addEventListener("change", function () { loadFile(state.sel, ui.file.files[0]); ui.file.value = ""; });
  ui.tvol.addEventListener("input", function () { var t = state.tracks[state.sel]; t.vol = +ui.tvol.value / 100; ui.tvolO.textContent = ui.tvol.value; applyMix(t); });
  ui.tpan.addEventListener("input", function () { var t = state.tracks[state.sel]; t.panv = +ui.tpan.value / 100; ui.tpanO.textContent = ui.tpan.value; applyMix(t); });
  ui.tpitch.addEventListener("input", function () { var t = state.tracks[state.sel]; t.pitch = +ui.tpitch.value; ui.tpitchO.textContent = t.pitch; });
  ui.tdec.addEventListener("input", function () { var t = state.tracks[state.sel]; t.dec = +ui.tdec.value / 100; ui.tdecO.textContent = ui.tdec.value; });
  ui.trev.addEventListener("change", function () { state.tracks[state.sel].rev = ui.trev.checked; });
  ui.tprobe.addEventListener("click", function () {
    initAudio(); if (ctx.state === "suspended") ctx.resume();
    playTrack(state.tracks[state.sel], ctx.currentTime);
  });

  /* ---------- Controles MIDI ---------- */
  function setStatus(msg, kind) {
    ui.midiStatus.textContent = msg;
    ui.midiStatus.className = "status" + (kind ? " " + kind : "");
  }
  function fillPorts(sel, ports, current) {
    sel.innerHTML = "";
    var none = document.createElement("option"); none.value = ""; none.textContent = ports.length ? tr("Ninguno") : tr("Sin puertos");
    sel.appendChild(none);
    ports.forEach(function (p) {
      var o = document.createElement("option"); o.value = p.id; o.textContent = p.name || p.id;
      if (p.id === current) o.selected = true;
      sel.appendChild(o);
    });
  }
  function refreshPorts() {
    if (!midi.access) return;
    var outs = [], ins = [];
    midi.access.outputs.forEach(function (p) { outs.push(p); });
    midi.access.inputs.forEach(function (p) { ins.push(p); });
    fillPorts(ui.midiOut, outs, midi.out ? midi.out.id : "");
    fillPorts(ui.midiIn, ins, midi.inp ? midi.inp.id : "");
    if (midi.out && !outs.some(function (p) { return p.id === midi.out.id; })) midi.out = null;
    if (midi.inp && !ins.some(function (p) { return p.id === midi.inp.id; })) midi.inp = null;
    var sm = sesSaved && sesSaved.midi;
    if (sm && !midi.out && sm.outName) {
      var po = outs.filter(function (p) { return p.name === sm.outName; })[0];
      if (po) { midi.out = po; ui.midiOut.value = po.id; resyncClock(); }
    }
    if (sm && !midi.inp && sm.inName) {
      var pi2 = ins.filter(function (p) { return p.name === sm.inName; })[0];
      if (pi2) { midi.inp = pi2; ui.midiIn.value = pi2.id; midi.inp.onmidimessage = onMidiMsg; }
    }
    setStatus(tr("MIDI conectado: {0} salida(s), {1} entrada(s).", outs.length, ins.length), "ok");
  }
  function connectMIDI() {
    if (!navigator.requestMIDIAccess) {
      setStatus(tr("Este navegador o marco no ofrece Web MIDI. Abre la página en Chrome o Edge de escritorio, fuera del visor."), "err");
      return;
    }
    setStatus(tr("Solicitando acceso MIDI…"));
    navigator.requestMIDIAccess({ sysex: false }).then(function (a) {
      midi.access = a; a.onstatechange = refreshPorts; refreshPorts();
    }).catch(function (err) {
      setStatus(tr("Acceso MIDI bloqueado ({0}). El visor puede impedirlo: abre la página en Chrome o Edge de escritorio y acepta el permiso.", (err && err.name) || "error"), "err");
    });
  }
  ui.midiBtn.addEventListener("click", connectMIDI);
  ui.midiOut.addEventListener("change", function () {
    midi.out = ui.midiOut.value && midi.access ? midi.access.outputs.get(ui.midiOut.value) : null;
    resyncClock();
  });
  ui.midiIn.addEventListener("change", function () {
    if (midi.inp) midi.inp.onmidimessage = null;
    midi.inp = ui.midiIn.value && midi.access ? midi.access.inputs.get(ui.midiIn.value) : null;
    if (midi.inp) midi.inp.onmidimessage = onMidiMsg;
  });
  ui.midiCh.addEventListener("change", function () { allNotesOff(); midi.ch = +ui.midiCh.value; });
  ui.midiVel.addEventListener("input", function () { midi.vel = +ui.midiVel.value; ui.midiVelO.textContent = midi.vel; });
  ui.midiClock.addEventListener("change", function () { midi.clockOut = ui.midiClock.checked; resyncClock(); });
  ui.midiLocal.addEventListener("change", function () { midi.local = ui.midiLocal.checked; });
  ui.midiSync.addEventListener("change", function () {
    if (state.playing) stop();
    state.sync = ui.midiSync.value;
    ext.ticks = 0;
    setPlayUI();
    if (state.sync === "ext" && !midi.inp) setStatus(tr("Elige una entrada MIDI que envíe el reloj (por ejemplo, el puerto virtual que usa Ableton)."), "err");
  });

  /* ---------- Dibujo ---------- */
  var cv = $("cv"), g = cv.getContext("2d"), cvB = $("cvB"), gB = cvB.getContext("2d"), view = "perc", W = 0, dpr = 1, lastStrip = "";
  function resize() {
    var r = $("dial").getBoundingClientRect();
    dpr = window.devicePixelRatio || 1; W = r.width;
    cv.width = Math.round(r.width * dpr); cv.height = Math.round(r.height * dpr);
    cvB.width = cv.width; cvB.height = cv.height;
    g.setTransform(dpr, 0, 0, dpr, 0, 0);
  }
  if (window.ResizeObserver) new ResizeObserver(resize).observe($("dial")); else window.addEventListener("resize", resize);

  function geom() {
    var c = W / 2, outer = W * 0.40, inner = W * 0.14, n = state.tracks.length;
    var gap = (outer - inner) / (n - 1);
    return { c: c, outer: outer, inner: inner, gap: gap, radius: function (i) { return outer - i * gap; } };
  }
  function ang(i, n) { return -Math.PI / 2 + (i / n) * Math.PI * 2; }
  function rgba(hex, a) {
    var n = parseInt(hex.slice(1), 16);
    return "rgba(" + (n >> 16) + "," + ((n >> 8) & 255) + "," + (n & 255) + "," + a + ")";
  }

  function draw() {
    requestAnimationFrame(draw);
    var st = "FW {{N}} │ CLK " + (state.sync === "ext" ? "EXT" : "INT") + " │ " + state.bpm + " BPM │ MIDI " +
      (midi.out ? (midi.out.name || "OUT") : "OFF") + " │ PAT " + LETTERS[state.cur] + " │ " + (state.playing ? "RUN" : "STOP");
    if (st !== lastStrip) { lastStrip = st; $("strip").textContent = st; }
    if (!W) return;
    var G = geom(), now = ctx ? ctx.currentTime : 0;
    bassPlayhead(now); theoryTick(now);
    if (view === "bass") { drawBassDial(now); return; }
    g.clearRect(0, 0, W, W);

    while (events.length && events[0].time <= now) { var e = events.shift(); hits[e.ti][e.step] = now; }
    if (events.length > 400) events.length = 0;

    var sel = state.tracks[state.sel];

    state.tracks.forEach(function (t, ti) {
      var r = G.radius(ti), isSel = ti === state.sel, dim = t.mute ? 0.3 : 1;
      g.beginPath(); g.arc(G.c, G.c, r, 0, Math.PI * 2);
      g.strokeStyle = rgba(t.color, (isSel ? 0.55 : 0.25) * dim); g.lineWidth = isSel ? 1.6 : 1; g.stroke();

      var pts = [];
      for (var i = 0; i < t.steps; i++) if (isActive(t, i)) {
        var a = ang(i, t.steps); pts.push([G.c + Math.cos(a) * r, G.c + Math.sin(a) * r]);
      }
      if (pts.length >= 2) {
        g.beginPath(); g.moveTo(pts[0][0], pts[0][1]);
        for (var j = 1; j < pts.length; j++) g.lineTo(pts[j][0], pts[j][1]);
        g.closePath();
        if (pts.length >= 3) { g.fillStyle = rgba(t.color, (isSel ? 0.14 : 0.06) * dim); g.fill(); }
        g.strokeStyle = rgba(t.color, (isSel ? 0.95 : 0.45) * dim); g.lineWidth = isSel ? 2 : 1.2; g.lineJoin = "round"; g.stroke();
      }

      for (var s = 0; s < t.steps; s++) {
        var an = ang(s, t.steps), x = G.c + Math.cos(an) * r, y = G.c + Math.sin(an) * r, on = isActive(t, s);
        var nr = Math.max(2.5, Math.min(6.5, G.gap * 0.17));
        var h = hits[ti][s] ? Math.max(0, 1 - (now - hits[ti][s]) / 0.25) : 0;
        if (h > 0) { g.beginPath(); g.arc(x, y, nr + 10 * h, 0, Math.PI * 2); g.fillStyle = rgba(t.color, 0.35 * h * dim); g.fill(); }
        g.beginPath(); g.arc(x, y, on ? nr * (1 + 0.35 * h) : nr * 0.75, 0, Math.PI * 2);
        if (on) { g.fillStyle = rgba(t.color, dim); g.fill(); }
        else { g.fillStyle = theme.bg; g.fill(); g.strokeStyle = rgba(t.color, 0.6 * dim); g.lineWidth = 1.2; g.stroke(); }
      }
    });

    // Numeración de pasos de la pista seleccionada, fuera del anillo exterior
    g.font = Math.max(10, Math.round(W * 0.02)) + "px 'IBM Plex Mono', monospace";
    g.textAlign = "center"; g.textBaseline = "middle";
    for (var k = 0; k < sel.steps; k++) {
      var ak = ang(k, sel.steps), rr = G.outer + Math.max(16, W * 0.04);
      g.fillStyle = rgba(sel.color, 0.8); g.fillText(String(k + 1), G.c + Math.cos(ak) * rr, G.c + Math.sin(ak) * rr);
    }

    // Cabezal
    if (state.playing && (ctx || state.sync === "ext")) {
      var ph = curPhase(now), pa = -Math.PI / 2 + (ph - Math.floor(ph)) * Math.PI * 2;
      g.beginPath(); g.moveTo(G.c, G.c); g.lineTo(G.c + Math.cos(pa) * (G.outer + 8), G.c + Math.sin(pa) * (G.outer + 8));
      g.strokeStyle = "rgba(233,237,245,0.55)"; g.lineWidth = 1.5; g.stroke();
    }

    // Centro: notación euclidiana de la pista seleccionada
    g.fillStyle = theme.fg; g.font = Math.round(W * 0.03) + "px 'Michroma', sans-serif";
    g.fillText("E(" + count(sel) + "," + sel.steps + ")", G.c, G.c - W * 0.012);
    g.fillStyle = theme.muted; g.font = Math.round(W * 0.02) + "px 'IBM Plex Mono', monospace";
    g.fillText(tr(sel.name).toUpperCase() + (sel.rot ? " · " + tr("ROT") + " " + sel.rot : ""), G.c, G.c + W * 0.026);
  }

  cv.addEventListener("pointerdown", function (e) {
    var r = cv.getBoundingClientRect(), x = e.clientX - r.left, y = e.clientY - r.top, G = geom();
    var dx = x - G.c, dy = y - G.c, d = Math.sqrt(dx * dx + dy * dy), best = -1, bd = 1e9;
    state.tracks.forEach(function (t, i) { var dd = Math.abs(G.radius(i) - d); if (dd < bd) { bd = dd; best = i; } });
    if (best < 0 || bd > G.gap * 0.5) return;
    var t = state.tracks[best], a = Math.atan2(dy, dx) + Math.PI / 2; if (a < 0) a += Math.PI * 2;
    var step = Math.round(a / (Math.PI * 2) * t.steps) % t.steps, bi = mod(step - t.rot, t.steps);
    t.mut = null;
    t.base[bi] = t.base[bi] ? 0 : 1;
    state.sel = best; syncAll();
  });

  /* ---------- Presets ---------- */
  var PKEY = "cc.presets", memPresets = {};
  function readPresets() { try { var r = localStorage.getItem(PKEY); return r ? JSON.parse(r) : memPresets; } catch (e) { return memPresets; } }
  function writePresets(o) { memPresets = o; try { localStorage.setItem(PKEY, JSON.stringify(o)); return true; } catch (e) { return false; } }
  function setPStatus(msg, kind) { ui.pStatus.textContent = msg; ui.pStatus.className = "status" + (kind ? " " + kind : ""); }

  function capturePreset(name) {
    state.patterns[state.cur] = snap();
    return {
      v: 1, app: "Clave Circular " + FW, name: name, names: state.patNames || null, bass: bassData(), arp: arpData(), gen: genData(),
      bpm: state.bpm, beats: state.beats, mode: state.mode, cur: state.cur,
      song: state.song.map(function (b) { return { pat: b.pat, reps: b.reps }; }),
      patterns: state.patterns.map(cloneSnap),
      tracks: state.tracks.map(function (t) {
        return { id: t.id, kit: t.kit, vol: t.vol, panv: t.panv, pitch: t.pitch, dec: t.dec, rev: t.rev, note: t.note, mute: t.mute, sample: t.sampleKey || null, ch: t.ch == null ? null : t.ch, prob: t.prob == null ? 100 : t.prob };
      })
    };
  }
  function validPreset(p) {
    if (!p || p.v !== 1 || !Array.isArray(p.patterns) || p.patterns.length !== 8 || !Array.isArray(p.tracks)) return false;
    return p.patterns.every(function (pt) {
      return Array.isArray(pt) && pt.length === state.tracks.length && pt.every(function (d) { return d && d.steps >= 2 && d.steps <= 32 && Array.isArray(d.base) && d.base.length === d.steps; });
    });
  }
  function applyPreset(p) {
    if (!validPreset(p)) { setPStatus(tr("Archivo de preset no válido para esta versión."), "err"); return; }
    if (state.playing && state.sync === "int") stop();
    state.bpm = Math.max(50, Math.min(200, +p.bpm || 100));
    state.beats = Math.max(2, Math.min(8, +p.beats || 4));
    state.mode = p.mode === "song" ? "song" : "loop"; ui.mode.value = state.mode;
    state.song = (p.song || []).map(function (b) { return { pat: Math.max(0, Math.min(7, +b.pat || 0)), reps: Math.max(1, Math.min(64, +b.reps || 1)) }; });
    state.patterns = p.patterns.map(cloneSnap);
    setGen(p.gen);
    if (p.bass) setBass(p.bass);
    if (p.arp) setArp(p.arp);
    state.patNames = Array.isArray(p.names) && p.names.length === 8 ? p.names.slice() : null;
    state.cur = Math.max(0, Math.min(7, +p.cur || 0)); state.queued = null; sch.pos = null;
    var pat = state.patterns[state.cur];
    state.tracks.forEach(function (t, k) { t.steps = pat[k].steps; t.base = pat[k].base.slice(); t.rot = pat[k].rot || 0; t.mut = null; });
    var jobs = [], missing = [];
    p.tracks.forEach(function (pt) {
      var t = null;
      state.tracks.forEach(function (x) { if (x.id === pt.id) t = x; });
      if (!t) return;
      t.kit = KITS[pt.kit] || pt.kit === "sample" ? pt.kit : "base";
      t.vol = +pt.vol >= 0 ? +pt.vol : 1; t.panv = +pt.panv || 0; t.pitch = +pt.pitch || 0; t.dec = +pt.dec > 0 ? +pt.dec : 1;
      t.rev = !!pt.rev; t.note = Math.max(0, Math.min(127, +pt.note || t.note)); t.mute = !!pt.mute;
      t.ch = (typeof pt.ch === "number" && pt.ch >= 0 && pt.ch <= 15) ? (pt.ch | 0) : null;
      t.prob = (typeof pt.prob === "number" && pt.prob >= 0 && pt.prob <= 100) ? pt.prob : 100;
      t.sampleKey = null; t.buf = null; t.bufRev = null; t.sampleName = "";
      applyMix(t);
      if (pt.sample) {
        var s = libByKey[pt.sample];
        if (s) jobs.push(ensureBuf(s).then(function () { setTrackSample(t, s); if (pt.kit !== "sample") t.kit = pt.kit; }));
        else { missing.push(pt.sample); if (t.kit === "sample") t.kit = "base"; }
      } else if (t.kit === "sample") t.kit = "base";
    });
    syncAll(); renderSong(); updateSongStatus();
    Promise.all(jobs).then(function () {
      syncAll();
      setPStatus((p.name === "sesión" ? tr("Sesión anterior recuperada.") : tr("Preset «{0}» cargado.", p.name || tr("sin nombre"))) + (missing.length ? tr(" Faltan muestras (carga su pack): {0}", missing.join(", ")) : ""), missing.length ? "err" : "ok");
    }).catch(function () { setPStatus(tr("Preset cargado, pero alguna muestra no se pudo decodificar."), "err"); });
  }
  function renderPList(sel) {
    var all = readPresets(), names = Object.keys(all).sort();
    ui.pList.innerHTML = "";
    var o0 = document.createElement("option"); o0.value = ""; o0.textContent = names.length ? tr("Elige un preset…") : tr("Sin presets guardados"); ui.pList.appendChild(o0);
    names.forEach(function (n) { var o = document.createElement("option"); o.value = n; o.textContent = n; ui.pList.appendChild(o); });
    if (sel && all[sel]) ui.pList.value = sel;
  }
  function slug(n) { return (n || "preset").toLowerCase().replace(/[^a-z0-9áéíóúñ]+/gi, "_").replace(/^_+|_+$/g, "") || "preset"; }
  function anchorSave(filename, blob) {
    try {
      var a = document.createElement("a"); a.href = URL.createObjectURL(blob); a.download = filename;
      document.body.appendChild(a); a.click();
      setTimeout(function () { URL.revokeObjectURL(a.href); a.remove(); }, 500);
      return true;
    } catch (e) { return false; }
  }
  function saveTextFile(filename, text) {
    var blob = new Blob([text], { type: "application/json" });
    if (window.showSaveFilePicker) {
      return window.showSaveFilePicker({ suggestedName: filename, types: [{ description: "Preset de Clave Circular", accept: { "application/json": [".json"] } }] })
        .then(function (h) { return h.createWritable(); })
        .then(function (w) { return w.write(blob).then(function () { return w.close(); }); })
        .then(function () { return true; })
        .catch(function (err) { if (err && err.name === "AbortError") return false; return anchorSave(filename, blob); });
    }
    return Promise.resolve(anchorSave(filename, blob));
  }

  /* ---------- Exportar MIDI y WAV ---------- */
  function setEStatus(msg, kind) { var e = $("expStatus"); e.textContent = msg; e.className = "status" + (kind ? " " + kind : ""); }
  function saveBlobFile(filename, blob, desc, mime, ext) {
    if (window.showSaveFilePicker) {
      var acc = {}; acc[mime] = [ext];
      return window.showSaveFilePicker({ suggestedName: filename, types: [{ description: desc, accept: acc }] })
        .then(function (h) { return h.createWritable(); })
        .then(function (w) { return w.write(blob).then(function () { return w.close(); }); })
        .then(function () { return true; })
        .catch(function (err) { if (err && err.name === "AbortError") return false; return anchorSave(filename, blob); });
    }
    return Promise.resolve(anchorSave(filename, blob));
  }
  /* Lista de patrones por vuelta: arreglo completo o patrón actual en bucle */
  function exportPlan() {
    state.patterns[state.cur] = snap();
    var n = parseInt($("expCycles").value, 10), plan = [], c;
    if (state.mode === "song" && state.song.length) {
      var total = 0; state.song.forEach(function (b) { total += b.reps; });
      if (!(n > 0)) n = total;
      for (c = 0; c < n; c++) plan.push(songPos(c).pat);
    } else {
      if (!(n > 0)) n = 4;
      for (c = 0; c < n; c++) plan.push(state.cur);
    }
    return plan;
  }
  function vlq(v) { var b = [v & 0x7F]; v >>= 7; while (v > 0) { b.unshift((v & 0x7F) | 0x80); v >>= 7; } return b; }
  function buildMidi(plan) {
    var PPQ = 480, ev = [], dur = Math.round(PPQ / 8);
    plan.forEach(function (pi, c) {
      state.tracks.forEach(function (t, ti) {
        if (t.mute) return;
        var d = state.patterns[pi][ti];
        for (var k = 0; k < d.steps; k++) {
          if (!d.base[mod(k - d.rot, d.steps)]) continue;
          var tick = Math.round((c + k / d.steps) * state.beats * PPQ);
          ev.push({ t: tick, o: 1, b: [0x90 | (t.ch == null ? midi.ch : t.ch), t.note & 127, midi.vel] });
          ev.push({ t: tick + dur, o: 0, b: [0x80 | (t.ch == null ? midi.ch : t.ch), t.note & 127, 0] });
        }
      });
    });
    if (bass.on) {
      var bd = Math.max(1, Math.round(PPQ * state.beats / bass.steps * 0.85));
      plan.forEach(function (pi2, c2) {
        for (var k2 = 0; k2 < bass.steps; k2++) {
          var st2 = bass.base[k2]; if (!st2) continue;
          var tk = Math.round((c2 + k2 / bass.steps) * state.beats * PPQ), nn = bassNoteFor(c2, k2) & 127;
          ev.push({ t: tk, o: 1, b: [0x90 | bass.ch, nn, st2 === 2 ? 112 : 92] });
          ev.push({ t: tk + bd, o: 0, b: [0x80 | bass.ch, nn, 0] });
        }
      });
    }
    if (arp.on) {
      var ad = Math.max(1, Math.round(PPQ * state.beats / arp.steps * arp.gate)), apat = ARHY[arp.rhy] || [1];
      plan.forEach(function (pi4, c4) {
        for (var k4 = 0; k4 < arp.steps; k4++) {
          if (!apat[k4 % apat.length]) continue;
          var tk4 = Math.round((c4 + k4 / arp.steps) * state.beats * PPQ), nn4 = arpNoteAt(c4, k4) & 127;
          ev.push({ t: tk4, o: 1, b: [0x90 | arp.ch, nn4, k4 % 4 === 0 ? 108 : 86] });
          ev.push({ t: tk4 + ad, o: 0, b: [0x80 | arp.ch, nn4, 0] });
        }
      });
    }
    ev.sort(function (a, b) { return a.t - b.t || a.o - b.o; });
    var tr = [], mpq = Math.round(60000000 / state.bpm);
    tr.push(0x00, 0xFF, 0x51, 0x03, (mpq >> 16) & 255, (mpq >> 8) & 255, mpq & 255);
    tr.push(0x00, 0xFF, 0x58, 0x04, state.beats & 255, 2, 24, 8);
    var name = "Clave Circular - Dark Empaths";
    tr.push(0x00, 0xFF, 0x03, name.length);
    for (var i = 0; i < name.length; i++) tr.push(name.charCodeAt(i) & 127);
    var last = 0;
    ev.forEach(function (e) { tr = tr.concat(vlq(e.t - last), e.b); last = e.t; });
    var end = Math.max(last, Math.round(plan.length * state.beats * PPQ));
    tr = tr.concat(vlq(end - last), [0xFF, 0x2F, 0x00]);
    var head = [0x4D, 0x54, 0x68, 0x64, 0, 0, 0, 6, 0, 0, 0, 1, (PPQ >> 8) & 255, PPQ & 255];
    var len = tr.length, th = [0x4D, 0x54, 0x72, 0x6B, (len >>> 24) & 255, (len >> 16) & 255, (len >> 8) & 255, len & 255];
    return new Uint8Array(head.concat(th, tr));
  }
  function wavFromBuffer(buf) {
    var ch = buf.numberOfChannels, n = buf.length, sr = buf.sampleRate, peak = 0, i, c;
    var data = []; for (c = 0; c < ch; c++) data.push(buf.getChannelData(c));
    for (c = 0; c < ch; c++) for (i = 0; i < n; i++) { var a = Math.abs(data[c][i]); if (a > peak) peak = a; }
    var g = peak > 0.98 ? 0.98 / peak : 1;
    var out = new DataView(new ArrayBuffer(44 + n * ch * 2));
    function ws(o, t) { for (var k = 0; k < t.length; k++) out.setUint8(o + k, t.charCodeAt(k)); }
    ws(0, "RIFF"); out.setUint32(4, 36 + n * ch * 2, true); ws(8, "WAVE"); ws(12, "fmt ");
    out.setUint32(16, 16, true); out.setUint16(20, 1, true); out.setUint16(22, ch, true);
    out.setUint32(24, sr, true); out.setUint32(28, sr * ch * 2, true); out.setUint16(32, ch * 2, true); out.setUint16(34, 16, true);
    ws(36, "data"); out.setUint32(40, n * ch * 2, true);
    var o = 44;
    for (i = 0; i < n; i++) for (c = 0; c < ch; c++) {
      var v = Math.max(-1, Math.min(1, data[c][i] * g));
      out.setInt16(o, v < 0 ? v * 0x8000 : v * 0x7FFF, true); o += 2;
    }
    return new Blob([out.buffer], { type: "audio/wav" });
  }
  function renderOffline(plan) {
    var OAC = window.OfflineAudioContext || window.webkitOfflineAudioContext;
    if (!OAC) return Promise.reject(new Error(tr("Este navegador no tiene OfflineAudioContext.")));
    var sr = 44100, secs = plan.length * cycleDur() + 2;
    var oc = new OAC(2, Math.ceil(sr * secs), sr);
    var sv = { ag: arp.g, bg: bass.g, bl: bass.last, ctx: ctx, master: master, noiseBuf: noiseBuf, out: OUT, gp: state.tracks.map(function (t) { return [t.g, t.p]; }) };
    function restore() {
      ctx = sv.ctx; master = sv.master; noiseBuf = sv.noiseBuf; OUT = sv.out; bass.g = sv.bg; bass.last = sv.bl; arp.g = sv.ag;
      state.tracks.forEach(function (t, i) { t.g = sv.gp[i][0]; t.p = sv.gp[i][1]; });
    }
    try {
      ctx = oc; master = oc.createGain(); master.gain.value = state.vol;
      var comp = oc.createDynamicsCompressor(); master.connect(comp); comp.connect(oc.destination);
      noiseBuf = oc.createBuffer(1, sr, sr);
      var nd = noiseBuf.getChannelData(0); for (var i = 0; i < sr; i++) nd[i] = Math.random() * 2 - 1;
      state.tracks.forEach(function (t) {
        t.g = oc.createGain(); t.p = oc.createStereoPanner ? oc.createStereoPanner() : null;
        if (t.p) { t.g.connect(t.p); t.p.connect(master); } else { t.g.connect(master); }
        applyMix(t);
      });
      bass.g = oc.createGain(); bass.g.gain.value = bass.vol * 0.7; bass.g.connect(master); bass.last = null;
      arp.g = oc.createGain(); arp.g.gain.value = arp.vol * 0.45; arp.g.connect(master);
      if (arp.on) { var apat2 = ARHY[arp.rhy] || [1]; plan.forEach(function (pi5, c5) {
        for (var k5 = 0; k5 < arp.steps; k5++) {
          if (!apat2[k5 % apat2.length]) continue;
          playArp((c5 + k5 / arp.steps) * cycleDur(), arpNoteAt(c5, k5), Math.max(0.03, cycleDur() / arp.steps * arp.gate), k5 % 4 === 0);
        }
      }); }
      if (bass.on) plan.forEach(function (pi3, c3) {
        for (var k3 = 0; k3 < bass.steps; k3++) {
          var st3 = bass.base[k3]; if (!st3) continue;
          playBass((c3 + k3 / bass.steps) * cycleDur(), bassNoteFor(c3, k3), cycleDur() / bass.steps * 0.85, st3 === 2);
        }
      });
      plan.forEach(function (pi, c) {
        state.tracks.forEach(function (t, ti) {
          if (t.mute) return;
          var d = state.patterns[pi][ti], tt = Object.assign({}, t, { steps: d.steps, base: d.base, rot: d.rot, mut: null });
          for (var k = 0; k < d.steps; k++) {
            if (!isActive(tt, k)) continue;
            playTrack(tt, (c + k / d.steps) * cycleDur());
          }
        });
      });
    } catch (e) { restore(); return Promise.reject(e); }
    return oc.startRendering().then(function (b) { restore(); return b; }, function (e) { restore(); throw e; });
  }
  $("expMidi").addEventListener("click", function () {
    if (state.playing && state.sync === "int") stop();
    var plan = exportPlan(), bytes = buildMidi(plan);
    var fname = "clave_circular_" + slug($("pname").value) + ".mid";
    saveBlobFile(fname, new Blob([bytes], { type: "audio/midi" }), "Archivo MIDI", "audio/midi", ".mid").then(function (ok) {
      setEStatus(ok ? tr("MIDI exportado: {0} vueltas, {1} bytes.", plan.length, bytes.length) : tr("Exportación cancelada o bloqueada por el navegador. Abre el archivo .html en Chrome o Edge."), ok ? "ok" : "err");
    });
  });
  $("expWav").addEventListener("click", function () {
    if (state.playing && state.sync === "int") stop();
    var plan = exportPlan();
    setEStatus(tr("Renderizando audio…"), "");
    renderOffline(plan).then(function (buf) {
      var blob = wavFromBuffer(buf), fname = "clave_circular_" + slug($("pname").value) + ".wav";
      return saveBlobFile(fname, blob, "Audio WAV", "audio/wav", ".wav").then(function (ok) {
        setEStatus(ok ? tr("WAV exportado: {0} vueltas, {1} s.", plan.length, (buf.length / buf.sampleRate).toFixed(1)) : tr("Exportación cancelada o bloqueada por el navegador. Abre el archivo .html en Chrome o Edge."), ok ? "ok" : "err");
      });
    }).catch(function (e) { setEStatus(tr("No se pudo renderizar: {0}", e && e.message ? e.message : e), "err"); });
  });

  ui.pSave.addEventListener("click", function () {
    var all = readPresets(), name = ui.pname.value.trim() || tr("Preset {0}", Object.keys(all).length + 1);
    all[name] = capturePreset(name);
    var ok = writePresets(all);
    ui.pname.value = name; renderPList(name);
    setPStatus(ok ? tr("Preset «{0}» guardado en este navegador.", name) : tr("El navegador no permite guardar aquí: el preset vive solo en esta sesión. Usa Exportar archivo."), ok ? "ok" : "err");
  });
  ui.pLoad.addEventListener("click", function () {
    var n = ui.pList.value; if (!n) return;
    applyPreset(readPresets()[n]); ui.pname.value = n;
  });
  ui.pDel.addEventListener("click", function () {
    var n = ui.pList.value; if (!n) return;
    var all = readPresets(); delete all[n]; writePresets(all); renderPList(); setPStatus(tr("Preset «{0}» borrado.", n));
  });
  ui.pExport.addEventListener("click", function () {
    var name = ui.pname.value.trim() || "preset";
    saveTextFile("ClaveCircular_" + slug(name) + ".json", JSON.stringify(capturePreset(name), null, 1)).then(function (ok) {
      setPStatus(ok ? tr("Archivo de preset exportado.") : tr("No se pudo guardar el archivo. Si abriste la página dentro de un visor, ábrela como archivo local en Chrome o Edge."), ok ? "ok" : "err");
    });
  });
  ui.pImportBtn.addEventListener("click", function () { ui.pImport.click(); });
  ui.pImport.addEventListener("change", function () {
    var f = ui.pImport.files[0]; ui.pImport.value = ""; if (!f) return;
    if (/\.png$/i.test(f.name) || f.type === "image/png") { f.arrayBuffer().then(function (b) { importPngBuf(b, f.name); }); return; }
    f.text().then(function (txt) {
      var p; try { p = JSON.parse(txt); } catch (e) { setPStatus(tr("El archivo no es un JSON válido."), "err"); return; }
      applyPreset(p);
      if (validPreset(p)) {
        var all = readPresets(), n = p.name || f.name.replace(/\.json$/i, ""); all[n] = p; writePresets(all); ui.pname.value = n; renderPList(n);
      }
    });
  });

  /* ---------- Paneles, diseño y skin ---------- */
  var LKEY = "cc.layout";
  var panelEl = $("panel"), mainEl = $("main");
  var panelB = $("panelB");
  var DEF_BOTTOM = ["pistas", "editar", "sonido"];
  var layout = { order: [], bottom: DEF_BOTTOM.slice(), collapsed: [], mode: "auto", skin: "eclipse" };
  var defaultOrder = [];
  var SKIN_COLORS = {
    base:    ["#f2c14e", "#2dd4bf", "#ff6b6b", "#b8a1ff", "#f472b6", "#84cc16", "#fb923c", "#60a5fa"],
    eclipse: ["#ffb347", "#38d0ff", "#ff3b4a", "#e6edf7", "#ff2f9e", "#ff7ac8", "#a855f7", "#3b82ff"],
    ruinas:  ["#ffb347", "#38d0ff", "#ff3b4a", "#e6edf7", "#ff2f9e", "#ff7ac8", "#a855f7", "#3b82ff"]
  };
  var theme = { bg: "#070a12", fg: "#e9edf5", muted: "#8897b4" };
  function readTheme() {
    var cs = getComputedStyle(document.documentElement);
    theme.bg = cs.getPropertyValue("--bg").trim() || theme.bg;
    theme.fg = cs.getPropertyValue("--fg").trim() || theme.fg;
    theme.muted = cs.getPropertyValue("--muted").trim() || theme.muted;
  }
  function lsGet(k) { try { return localStorage.getItem(k); } catch (e) { return null; } }
  function lsSet(k, v) { try { localStorage.setItem(k, v); } catch (e) { /* sin almacenamiento */ } }
  function blocksIn(el) { return Array.prototype.slice.call(el.querySelectorAll(":scope > .block")); }
  function blocksAll() { return blocksIn(panelEl).concat(blocksIn(panelB)); }
  function idOf(b) { return b.getAttribute("data-id"); }
  function effMode() {
    var m = layout.mode; if (m !== "auto") return m;
    var w = window.innerWidth; return w >= 1180 ? "layL" : (w >= 760 ? "lay3" : "lay1");
  }
  function saveLayout() {
    layout.order = blocksIn(panelEl).map(idOf);
    if (effMode() === "layL") layout.bottom = blocksIn(panelB).map(idOf);
    layout.collapsed = blocksAll().filter(function (b) { return b.querySelector(":scope > .bb").hidden; }).map(idOf);
    lsSet(LKEY, JSON.stringify(layout));
  }
  function distribute() {
    var L = effMode() === "layL", byId = {};
    blocksAll().forEach(function (b) { byId[idOf(b)] = b; });
    var bottom = L ? layout.bottom.filter(function (id) { return byId[id]; }) : [], seq = [];
    layout.order.concat(defaultOrder).forEach(function (id) { if (byId[id] && seq.indexOf(id) < 0 && bottom.indexOf(id) < 0) seq.push(id); });
    seq.forEach(function (id) { panelEl.appendChild(byId[id]); });
    bottom.forEach(function (id) { panelB.appendChild(byId[id]); });
    panelB.hidden = !L;
  }
  function setCollapsed(b, on) {
    b.querySelector(":scope > .bb").hidden = on;
    var tg = b.querySelector(".tg"); tg.textContent = on ? "+" : "–";
    tg.setAttribute("aria-label", on ? tr("Desplegar panel") : tr("Plegar panel"));
  }
  function setupPanels() {
    Array.prototype.slice.call(panelEl.children).forEach(function (b) {
      if (!b.classList.contains("block")) return;
      var lab = b.firstElementChild, body = document.createElement("div"), head = document.createElement("div");
      body.className = "bb"; head.className = "bh";
      while (lab.nextSibling) body.appendChild(lab.nextSibling);
      head.innerHTML = '<button type="button" class="grip" aria-label="' + tr("Arrastrar panel") + '">⠿</button><span class="ttl"></span>' +
        '<button type="button" class="mv up" aria-label="' + tr("Subir panel") + '">↑</button><button type="button" class="mv dn" aria-label="' + tr("Bajar panel") + '">↓</button><button type="button" class="mv zz" aria-label="' + tr("Mover al otro lado") + '">⇄</button>' +
        '<button type="button" class="tg" aria-label="' + tr("Plegar panel") + '">–</button>';
      head.querySelector(".ttl").replaceWith(lab);
      b.appendChild(head); b.appendChild(body);
      defaultOrder.push(b.getAttribute("data-id"));

      head.querySelector(".up").addEventListener("click", function () {
        var p = b.previousElementSibling; if (p) { panelEl.insertBefore(b, p); saveLayout(); }
      });
      head.querySelector(".dn").addEventListener("click", function () {
        var n = b.nextElementSibling; if (n) { panelEl.insertBefore(n, b); saveLayout(); }
      });
      head.querySelector(".zz").addEventListener("click", function () {
        (b.parentElement === panelB ? panelEl : panelB).appendChild(b); saveLayout();
      });
      head.querySelector(".tg").addEventListener("click", function () { setCollapsed(b, !body.hidden); saveLayout(); });
      head.querySelector(".grip").addEventListener("pointerdown", function (e) {
        e.preventDefault(); b.classList.add("dragging"); mainEl.classList.add("dragmode");
        function move(ev) {
          var el = document.elementFromPoint(ev.clientX, ev.clientY), t = el && el.closest ? el.closest(".block") : null;
          if (t && t !== b && (t.parentElement === panelEl || t.parentElement === panelB)) {
            var r = t.getBoundingClientRect(), after = ev.clientY > r.top + r.height / 2;
            t.parentElement.insertBefore(b, after ? t.nextSibling : t);
            return;
          }
          var z = el && el.closest ? el.closest(".panel") : null;
          if (z && !z.hidden && !z.querySelector(":scope > .block:not(.dragging)")) z.appendChild(b);
        }
        function up() {
          b.classList.remove("dragging"); mainEl.classList.remove("dragmode");
          document.removeEventListener("pointermove", move); document.removeEventListener("pointerup", up); document.removeEventListener("pointercancel", up);
          saveLayout();
        }
        document.addEventListener("pointermove", move); document.addEventListener("pointerup", up); document.addEventListener("pointercancel", up);
      });
    });
  }
  var lastEff = "";
  function applyMode(m) {
    if (["auto", "layL", "lay1", "lay2", "lay3"].indexOf(m) < 0) m = "auto";
    layout.mode = m; ui.layoutSel.value = m;
    var e = effMode(); lastEff = e;
    mainEl.className = "main " + e;
    document.querySelector(".wrap").classList.toggle("wide", e === "layL");
    distribute();
  }
  window.addEventListener("resize", function () {
    if (layout.mode === "auto" && effMode() !== lastEff) { saveLayout(); applyMode("auto"); resize(); }
  });
  function applySkin(k) {
    if (!SKIN_COLORS[k]) k = "eclipse";
    document.documentElement.setAttribute("data-skin", k);
    state.tracks.forEach(function (t, i) { t.color = SKIN_COLORS[k][i]; });
    readTheme(); renderTracks(); ui.skinSel.value = k; layout.skin = k;
  }
  function applyOrder(order, collapsed) {
    layout.order = order.slice();
    blocksAll().forEach(function (b) { setCollapsed(b, collapsed.indexOf(idOf(b)) >= 0); });
    distribute();
  }
  function loadLayout() {
    var saved = null;
    try { saved = JSON.parse(lsGet(LKEY) || "null"); } catch (e) { saved = null; }
    if (saved) {
      layout.order = saved.order || []; layout.collapsed = saved.collapsed || []; layout.mode = saved.mode || "auto"; layout.skin = saved.skin || "eclipse";
      if (saved.bottom) layout.bottom = saved.bottom;
    }
    applyOrder(layout.order, layout.collapsed); applyMode(layout.mode); applySkin(layout.skin);
  }
  ui.skinSel.addEventListener("change", function () { applySkin(ui.skinSel.value); saveLayout(); });
  ui.layoutSel.addEventListener("change", function () { applyMode(ui.layoutSel.value); saveLayout(); });
  ui.layoutReset.addEventListener("click", function () {
    layout.bottom = DEF_BOTTOM.slice(); applyOrder(defaultOrder, []); applyMode("auto"); saveLayout(); resize();
  });

  function relabelPanels() {
    blocksAll().forEach(function (b) {
      var h = b.querySelector(".bh"); if (!h) return;
      h.querySelector(".grip").setAttribute("aria-label", tr("Arrastrar panel"));
      h.querySelector(".up").setAttribute("aria-label", tr("Subir panel"));
      h.querySelector(".dn").setAttribute("aria-label", tr("Bajar panel"));
      h.querySelector(".zz").setAttribute("aria-label", tr("Mover al otro lado"));
      setCollapsed(b, b.querySelector(":scope > .bb").hidden);
    });
  }
  function setLang(l) {
    if (LANGS.indexOf(l) < 0) l = "es";
    LANG = l; lsSet("cc.lang", l); $("langSel").value = l;
    i18nStatic(); fillScenes(); fillCopyTo();
    renderTracks(); syncEditor(); renderChips(); updateSongStatus(); setPlayUI();
    renderPacks(); renderKitAll(); renderPList($("pList").value); relabelPanels(); relabelBass();
  }
  $("langSel").addEventListener("change", function () { setLang($("langSel").value); });

  var dialEl = $("dial");
  function readEntry(entry, path, out) {
    return new Promise(function (res) {
      if (entry.isFile) {
        entry.file(function (f) { out.push({ file: f, path: path + entry.name }); res(); }, function () { res(); });
      } else if (entry.isDirectory) {
        var rd = entry.createReader(), all = [];
        (function more() {
          rd.readEntries(function (es) {
            if (!es.length) { Promise.all(all.map(function (e) { return readEntry(e, path + entry.name + "/", out); })).then(res); }
            else { all = all.concat(Array.prototype.slice.call(es)); more(); }
          }, function () { res(); });
        })();
      } else res();
    });
  }
  dialEl.addEventListener("dragover", function (e) { e.preventDefault(); });
  dialEl.addEventListener("drop", function (e) {
    e.preventDefault();
    var dt = e.dataTransfer; if (!dt) return;
    var r = cv.getBoundingClientRect(), G = geom(), dx = e.clientX - r.left - G.c, dy = e.clientY - r.top - G.c;
    var d = Math.sqrt(dx * dx + dy * dy), best = state.sel, bd = 1e9;
    state.tracks.forEach(function (t, i) { var dd = Math.abs(G.radius(i) - d); if (dd < bd) { bd = dd; best = i; } });
    var ents = [], hasDir = false;
    if (dt.items && dt.items.length) {
      Array.prototype.forEach.call(dt.items, function (it) {
        var en = it.webkitGetAsEntry ? it.webkitGetAsEntry() : null;
        if (en) { ents.push(en); if (en.isDirectory) hasDir = true; }
      });
    }
    if (ents.length && (hasDir || ents.length > 1)) {
      var out = [];
      Promise.all(ents.map(function (en) { return readEntry(en, "", out); })).then(function () { loadPackFromEntries(out, "Sueltas", true); });
    } else if (dt.files && dt.files[0]) {
      loadFile(best, dt.files[0]);
    }
  });

  /* ---------- Salidas de audio ---------- */
  var aud = { devs: [], master: "", masterLabel: "", split: false };
  function audStatus(m, k) { var e = $("audStatus"); e.textContent = m; e.className = "status" + (k ? " " + k : ""); }
  function devLabel(id) { var l = ""; aud.devs.forEach(function (d) { if (d.deviceId === id) l = d.label || id; }); return l; }
  function fillDevSelect(sel, cur) {
    sel.innerHTML = "";
    var o0 = document.createElement("option"); o0.value = ""; o0.textContent = tr("Predeterminada del sistema"); sel.appendChild(o0);
    aud.devs.forEach(function (d) { var o = document.createElement("option"); o.value = d.deviceId; o.textContent = d.label || d.deviceId.slice(0, 8); sel.appendChild(o); });
    sel.value = cur || "";
    if (sel.value !== (cur || "")) sel.value = "";
  }
  function setMasterSink(id) {
    aud.master = id || "";
    if (!ctx) return Promise.resolve();
    if (!ctx.setSinkId) { audStatus(tr("Este navegador no permite elegir la salida. Usa Chrome o Edge reciente."), "err"); return Promise.resolve(); }
    return ctx.setSinkId(id || "").then(function () { audStatus(id ? tr("Salida general: {0}", devLabel(id) || id) : tr("Salida general: predeterminada."), "ok"); })
      .catch(function (e) { audStatus(tr("No se pudo usar esa salida ({0}).", (e && e.name) || "error"), "err"); });
  }
  function routeTrack(t) {
    /* t.out vacío = va al mezclador general; con valor = sale por su propio dispositivo */
    if (!ctx || !t.p) return;
    var want = aud.split && t.out ? t.out : "";
    try { t.p.disconnect(); } catch (e) { /* nada */ }
    if (!want) {
      t.p.connect(master);
      if (t.el) { try { t.el.pause(); } catch (e2) { /* nada */ } t.el.srcObject = null; t.el = null; t.dest = null; }
      return;
    }
    if (!t.dest) { t.dest = ctx.createMediaStreamDestination(); t.el = new Audio(); t.el.srcObject = t.dest.stream; }
    t.p.connect(t.dest);
    var go = function () { return t.el.play().catch(function () { /* requiere gesto */ }); };
    if (t.el.setSinkId) t.el.setSinkId(want).then(go).catch(function (e) { audStatus(tr("No se pudo usar esa salida ({0}).", (e && e.name) || "error"), "err"); });
    else go();
  }
  function routeAll() { state.tracks.forEach(routeTrack); }
  function renderAudTracks() {
    var box = $("audTracks"); box.innerHTML = "";
    if (!aud.split) return;
    state.tracks.forEach(function (t) {
      var lab = document.createElement("label"); lab.className = "sel-field";
      var sp = document.createElement("span"); sp.textContent = t.name; lab.appendChild(sp);
      var sel = document.createElement("select"); lab.appendChild(sel);
      fillDevSelect(sel, t.out);
      sel.addEventListener("change", function () { t.out = sel.value; t.outLabel = devLabel(sel.value); routeTrack(t); });
      box.appendChild(lab);
    });
  }
  function scanDevices() {
    var md = navigator.mediaDevices;
    if (!md || !md.enumerateDevices) { audStatus(tr("Este navegador no permite elegir la salida. Usa Chrome o Edge reciente."), "err"); return Promise.resolve(); }
    function list() {
      return md.enumerateDevices().then(function (all) {
        aud.devs = all.filter(function (d) { return d.kind === "audiooutput" && d.deviceId !== "default" && d.deviceId !== "communications"; });
        fillDevSelect($("audOut"), aud.master); renderAudTracks();
        audStatus(tr("{0} salida(s) encontradas.", aud.devs.length), aud.devs.length ? "ok" : "err");
      });
    }
    return list().then(function () {
      var blank = aud.devs.length && aud.devs.every(function (d) { return !d.label; });
      if ((blank || !aud.devs.length) && md.selectAudioOutput) return md.selectAudioOutput().then(list).catch(function () { /* cancelado */ });
    });
  }
  $("audScan").addEventListener("click", scanDevices);
  $("audOut").addEventListener("change", function () { aud.masterLabel = devLabel($("audOut").value); setMasterSink($("audOut").value); });
  $("audSplit").addEventListener("change", function () { aud.split = $("audSplit").checked; renderAudTracks(); routeAll(); });
  function audRestore(a) {
    if (!a) return;
    aud.master = a.master || ""; aud.masterLabel = a.masterLabel || ""; aud.split = !!a.split; $("audSplit").checked = aud.split;
    (a.tracks || []).forEach(function (x) { state.tracks.forEach(function (t) { if (t.id === x.id) { t.out = x.out || ""; t.outLabel = x.label || ""; } }); });
    scanDevices().then(function () { if (aud.master) setMasterSink(aud.master); renderAudTracks(); routeAll(); });
  }
  function audCapture() {
    return { master: aud.master, masterLabel: aud.masterLabel, split: aud.split,
      tracks: state.tracks.filter(function (t) { return t.out; }).map(function (t) { return { id: t.id, out: t.out, label: t.outLabel || "" }; }) };
  }

  /* ---------- Captura PNG con metadatos ---------- */
  var CRC_T = null;
  function crc32(u8) {
    if (!CRC_T) { CRC_T = []; for (var n = 0; n < 256; n++) { var c = n; for (var k = 0; k < 8; k++) c = (c & 1) ? (0xEDB88320 ^ (c >>> 1)) : (c >>> 1); CRC_T[n] = c >>> 0; } }
    var crc = 0xFFFFFFFF;
    for (var i = 0; i < u8.length; i++) crc = CRC_T[(crc ^ u8[i]) & 255] ^ (crc >>> 8);
    return (crc ^ 0xFFFFFFFF) >>> 0;
  }
  function u8FromStr(str) { var a = new Uint8Array(str.length); for (var i = 0; i < str.length; i++) a[i] = str.charCodeAt(i) & 255; return a; }
  function pngAddText(buf, key, text) {
    var src = new Uint8Array(buf), kb = u8FromStr(key + "\0" + text);
    var chunk = new Uint8Array(12 + kb.length), dv = new DataView(chunk.buffer);
    dv.setUint32(0, kb.length); chunk.set(u8FromStr("tEXt"), 4); chunk.set(kb, 8);
    dv.setUint32(8 + kb.length, crc32(chunk.subarray(4, 8 + kb.length)));
    var iend = src.length - 12, out = new Uint8Array(src.length + chunk.length);
    out.set(src.subarray(0, iend), 0); out.set(chunk, iend); out.set(src.subarray(iend), iend + chunk.length);
    return out;
  }
  function pngReadText(buf, key) {
    var u = new Uint8Array(buf), dv = new DataView(buf), sig = [137, 80, 78, 71, 13, 10, 26, 10];
    for (var i = 0; i < 8; i++) if (u[i] !== sig[i]) return null;
    var pos = 8;
    while (pos + 12 <= u.length) {
      var len = dv.getUint32(pos), type = String.fromCharCode(u[pos + 4], u[pos + 5], u[pos + 6], u[pos + 7]);
      if (type === "tEXt") {
        var body = u.subarray(pos + 8, pos + 8 + len), z = body.indexOf(0), k = "";
        for (var j = 0; j < z; j++) k += String.fromCharCode(body[j]);
        if (k === key) { var t = ""; for (var m = z + 1; m < body.length; m++) t += String.fromCharCode(body[m]); return t; }
      }
      if (type === "IEND") break;
      pos += 12 + len;
    }
    return null;
  }
  function b64utf8(str) { return btoa(unescape(encodeURIComponent(str))); }
  function unb64utf8(b) { return decodeURIComponent(escape(atob(b))); }
  function makeShot(name) {
    var S2 = 1100, HD = 84, FT = 170, c2 = document.createElement("canvas");
    c2.width = S2; c2.height = HD + S2 + FT;
    var x = c2.getContext("2d");
    x.fillStyle = theme.bg; x.fillRect(0, 0, c2.width, c2.height);
    x.drawImage(cv, 0, HD, S2, S2);
    x.fillStyle = theme.fg; x.font = "600 30px 'IBM Plex Mono', monospace"; x.textBaseline = "middle";
    x.fillText("CLAVE CIRCULAR · " + (name || "sesión"), 28, HD / 2 - 8);
    x.fillStyle = theme.muted; x.font = "18px 'IBM Plex Mono', monospace";
    x.fillText("FW " + FW + " · " + state.bpm + " BPM · patrón " + LETTERS[state.cur] + " · " + (state.mode === "song" ? "canción " + state.song.map(function (b) { return LETTERS[b.pat] + "×" + b.reps; }).join(" → ") : "bucle"), 28, HD / 2 + 24);
    var y = HD + S2 + 26;
    state.tracks.forEach(function (t, i) {
      var col = i % 2, row = Math.floor(i / 2), tx = 28 + col * 540, ty = y + row * 30;
      x.fillStyle = t.color; x.fillRect(tx, ty - 9, 14, 14);
      x.fillStyle = theme.fg; x.font = "17px 'IBM Plex Mono', monospace";
      x.fillText(t.name + "  " + count(t) + "/" + t.steps + (t.rot ? "  rot " + t.rot : "") + "  " + (t.kit || "base"), tx + 24, ty - 2);
    });
    return c2;
  }
  function saveShot() {
    var nm = (ui.pname.value || "").trim() || "captura";
    var so = captureSession(); so.name = nm; var j = JSON.stringify(so); var meta = b64utf8(j);
    var c2 = makeShot(nm);
    c2.toBlob(function (blob) {
      if (!blob) { setPStatus(tr("No se pudo crear la captura."), "err"); return; }
      blob.arrayBuffer().then(function (buf) {
        var out = pngAddText(buf, "ClaveCircular", meta);
        saveBlobFile("clave_" + slug(nm) + ".png", new Blob([out], { type: "image/png" }), "Captura PNG", "image/png", ".png").then(function (ok) {
          if (ok) setPStatus(tr("Captura guardada. Contiene la sesión completa: puedes abrirla con «Importar archivo…»."), "ok");
        });
      });
    }, "image/png");
  }
  $("pShot").addEventListener("click", saveShot);
  function importPngBuf(buf, fname) {
    var t = pngReadText(buf, "ClaveCircular"), p = null;
    if (t) { try { p = JSON.parse(unb64utf8(t)); } catch (e) { p = null; } }
    if (!p) { setPStatus(tr("Esta imagen no trae datos de Clave Circular."), "err"); return; }
    applyPreset(p); applySessionExtras(p);
    if (p.layout) applyLayoutData(p.layout);
    if (p.audio) audRestore(p.audio);
    var all = readPresets(), n = fname.replace(/\.png$/i, "").replace(/^clave_/, ""); if (validPreset(p)) { all[n] = p; writePresets(all); ui.pname.value = n; renderPList(n); }
  }

  /* ---------- Bajo: interfaz ---------- */
  var bGridEls = [], bCurIdx = -1;
  var bassDirty = true, tLastKey = "";
  function noteLabel(n) { return tr(NOTE_ES[((n % 12) + 12) % 12]); }
  function chordInfo(idx) {
    var pg = progOf(bass.prog), r = pg.d[idx], sc = SCALES[pg.sc];
    var rt = sc[r % 7], th = sc[(r + 2) % 7], fi = sc[(r + 4) % 7];
    var i3 = ((th - rt) % 12 + 12) % 12, i5 = ((fi - rt) % 12 + 12) % 12, q = i5 === 6 ? "°" : (i3 === 3 ? "m" : "");
    var toks = pg.name.replace(/\s*\(.*\)/, "").split(" – ");
    var pcs = [(bass.root + rt) % 12, (bass.root + th) % 12, (bass.root + fi) % 12];
    return { pg: pg, deg: r, pcs: pcs, name: noteLabel(pcs[0]) + q, num: toks[idx % toks.length] };
  }
  function showBassInfo() {
    var e = $("bInfo"); if (!e) return;
    var pg = progOf(bass.prog), cyc = state.playing ? sch.cycle : 0, idx = chordIdxAt(cyc);
    e.textContent = tr("Raíz ahora: {0} · acorde {1} de {2}", noteLabel(bassRootNote(cyc)), idx + 1, pg.d.length);
    var box = $("bChords"); if (!box) return; box.innerHTML = "";
    pg.d.forEach(function (d, k) { var ci = chordInfo(k), sp = document.createElement("span"); sp.textContent = ci.num + " · " + ci.name; if (k === idx) sp.className = "now"; box.appendChild(sp); });
    bassDirty = true;
  }
  var theoryHits = [];
  var cssC = { t: 0, accent: "#f2c14e", line: "#2a3550" };
  function cssNow() {
    var n = performance.now();
    if (n - cssC.t > 1000) { var cs = getComputedStyle(document.documentElement); cssC.accent = cs.getPropertyValue("--accent").trim() || cssC.accent; cssC.line = cs.getPropertyValue("--line").trim() || cssC.line; cssC.t = n; }
    return cssC;
  }
  function drawTheory(chordIdx) {
    var c = $("bTheory"); if (!c || !c.clientWidth) return;
    var d = window.devicePixelRatio || 1, w = Math.round(c.clientWidth * d);
    if (c.width !== w) { c.width = w; c.height = w; }
    var x = c.getContext("2d"), S = c.width, col = cssNow(), cx = S / 2, R = S * 0.36;
    x.clearRect(0, 0, S, S); theoryHits = [];
    var pg = progOf(bass.prog), sc = SCALES[pg.sc], inScale = {};
    sc.forEach(function (v) { inScale[(bass.root + v) % 12] = true; });
    if ($("bCircle").value === "tonnetz") { drawTonnetz(x, S, d, col, inScale, chordIdx); return; }
    if ($("bCircle").value === "liss") { drawLiss(x, S, d, col, chordIdx); return; }
    if ($("bCircle").value === "rays") { drawRays(x, S, d, col, chordIdx); return; }
    if ($("bCircle").value === "hex") { drawHex(x, S, d, col, chordIdx); return; }
    if ($("bCircle").value === "torus") { drawTorus(x, S, d, col, chordIdx); return; }
    var fifths = $("bCircle").value === "fifths";
    function pos(pc) { var q = fifths ? (pc * 7) % 12 : pc, a = -Math.PI / 2 + q * Math.PI / 6; return [cx + R * Math.cos(a), cx + R * Math.sin(a)]; }
    x.lineWidth = d; x.strokeStyle = col.line; x.beginPath(); x.arc(cx, cx, R, 0, Math.PI * 2); x.stroke();
    var ci = chordIdx >= 0 ? chordIdx : 0, info = chordInfo(ci);
    var roots = pg.d.map(function (_, k) { return chordInfo(k).pcs[0]; });
    x.strokeStyle = theme.muted; x.fillStyle = theme.muted; x.setLineDash([4 * d, 4 * d]);
    for (var k = 0; k < roots.length; k++) {
      var a1 = pos(roots[k]), a2 = pos(roots[(k + 1) % roots.length]);
      if (roots.length === 1 || (a1[0] === a2[0] && a1[1] === a2[1])) continue;
      x.beginPath(); x.moveTo(a1[0], a1[1]); x.lineTo(a2[0], a2[1]); x.stroke();
      var ang2 = Math.atan2(a2[1] - a1[1], a2[0] - a1[0]), mx = (a1[0] + a2[0]) / 2, my = (a1[1] + a2[1]) / 2;
      x.setLineDash([]); x.beginPath(); x.moveTo(mx + 7 * d * Math.cos(ang2), my + 7 * d * Math.sin(ang2));
      x.lineTo(mx + 7 * d * Math.cos(ang2 + 2.5), my + 7 * d * Math.sin(ang2 + 2.5)); x.lineTo(mx + 7 * d * Math.cos(ang2 - 2.5), my + 7 * d * Math.sin(ang2 - 2.5)); x.closePath(); x.fill(); x.setLineDash([4 * d, 4 * d]);
    }
    x.setLineDash([]);
    var tp = info.pcs.map(pos);
    x.fillStyle = col.accent; x.globalAlpha = 0.22; x.beginPath(); x.moveTo(tp[0][0], tp[0][1]); x.lineTo(tp[1][0], tp[1][1]); x.lineTo(tp[2][0], tp[2][1]); x.closePath(); x.fill(); x.globalAlpha = 1;
    x.strokeStyle = col.accent; x.lineWidth = 2 * d; x.stroke();
    x.font = (12 * d) + "px 'IBM Plex Mono', monospace"; x.textAlign = "center"; x.textBaseline = "middle";
    for (var pc = 0; pc < 12; pc++) {
      var pp = pos(pc), on = !!inScale[pc], isT = pc === bass.root % 12, inCh = info.pcs.indexOf(pc) >= 0, rad = (inCh ? 17 : 14) * d;
      x.beginPath(); x.arc(pp[0], pp[1], rad, 0, Math.PI * 2);
      if (on) { x.fillStyle = inCh ? col.accent : "rgba(255,255,255,0.80)"; x.fill(); } else { x.strokeStyle = col.line; x.lineWidth = d; x.stroke(); }
      if (isT) { x.strokeStyle = col.accent; x.lineWidth = 2.5 * d; x.beginPath(); x.arc(pp[0], pp[1], rad + 4 * d, 0, Math.PI * 2); x.stroke(); }
      x.fillStyle = on ? "#000" : theme.muted; x.fillText(noteLabel(pc), pp[0], pp[1]);
    }
    x.fillStyle = theme.fg; x.font = "600 " + (22 * d) + "px 'IBM Plex Mono', monospace"; x.fillText(info.name, cx, cx - 8 * d);
    x.fillStyle = theme.muted; x.font = (13 * d) + "px 'IBM Plex Mono', monospace"; x.fillText(info.num + " · " + tr(pg.g), cx, cx + 16 * d);
  }
  /* ---------- Tonnetz: retícula de quintas (horizontal) y terceras; triángulo = acorde; espejo = acorde relativo ---------- */
  var TON = null, SQ3 = Math.sqrt(3) / 2;
  function tonXY(i, j) { return [i + j / 2, -j * SQ3]; }
  function tonBuild() {
    TON = [];
    for (var i = -10; i <= 10; i++) for (var j = -10; j <= 10; j++) {
      var p = mod(7 * i + 4 * j, 12), a = [tonXY(i, j), tonXY(i + 1, j), tonXY(i, j + 1)], b = [tonXY(i + 1, j), tonXY(i, j + 1), tonXY(i + 1, j + 1)];
      TON.push({ key: "M" + p, root: p, minor: false, pts: a, cx: (a[0][0] + a[1][0] + a[2][0]) / 3, cy: (a[0][1] + a[1][1] + a[2][1]) / 3 });
      var rm = mod(p + 4, 12);
      TON.push({ key: "m" + rm, root: rm, minor: true, pts: b, cx: (b[0][0] + b[1][0] + b[2][0]) / 3, cy: (b[0][1] + b[1][1] + b[2][1]) / 3 });
    }
  }
  function triadKey(pcs) {
    for (var k = 0; k < 3; k++) {
      var r = pcs[k], s = pcs.map(function (v) { return mod(v - r, 12); }).sort(function (a, b) { return a - b; }).join(",");
      if (s === "0,4,7") return "M" + r;
      if (s === "0,3,7") return "m" + r;
    }
    return null;
  }
  function tonNear(key, rx, ry) {
    var best = null, bd = 1e9;
    TON.forEach(function (t) { if (t.key !== key) return; var dd = (t.cx - rx) * (t.cx - rx) + (t.cy - ry) * (t.cy - ry); if (dd < bd) { bd = dd; best = t; } });
    return best;
  }
  function drawTonnetz(x, S, d, col, inScale, chordIdx) {
    if (!TON) tonBuild();
    var pg = progOf(bass.prog), ci = chordIdx >= 0 ? chordIdx : 0, info = chordInfo(ci), n = pg.d.length, ref = [0, 0], path = [], sx0 = 0, sy0 = 0, cnt = 0, k;
    for (k = 0; k < n; k++) {
      var tk = triadKey(chordInfo(k).pcs), t = tk ? tonNear(tk, ref[0], ref[1]) : null;
      path.push(t); if (t) { ref = [t.cx, t.cy]; sx0 += t.cx; sy0 += t.cy; cnt++; }
    }
    var vx = cnt ? sx0 / cnt : 0, vy = cnt ? sy0 / cnt : 0, u = S * 0.12, cx = S / 2, cy = S * 0.5;
    function scr(p) { return [cx + (p[0] - vx) * u, cy + (p[1] - vy) * u]; }
    var cur = path[ci], curK = triadKey(info.pcs), MIR = "#7aa2ff";
    x.lineWidth = d; x.strokeStyle = col.line;
    for (var i = -10; i <= 10; i++) for (var j = -10; j <= 10; j++) {
      var a = scr(tonXY(i, j));
      if (a[0] < -u || a[0] > S + u || a[1] < -u || a[1] > S + u) continue;
      [[1, 0], [0, 1], [1, -1]].forEach(function (dv) { var b = scr(tonXY(i + dv[0], j + dv[1])); x.beginPath(); x.moveTo(a[0], a[1]); x.lineTo(b[0], b[1]); x.stroke(); });
    }
    function tri(t, color, alpha, lw) { if (!t) return; var q = t.pts.map(scr); x.fillStyle = color; x.globalAlpha = alpha; x.beginPath(); x.moveTo(q[0][0], q[0][1]); x.lineTo(q[1][0], q[1][1]); x.lineTo(q[2][0], q[2][1]); x.closePath(); x.fill(); x.globalAlpha = 1; x.strokeStyle = color; x.lineWidth = lw * d; x.stroke(); }
    var mirror = null, pPar = null, pLid = null, rK = null;
    if (cur) {
      var r = cur.root;
      rK = cur.minor ? "M" + mod(r + 3, 12) : "m" + mod(r + 9, 12);
      var pK = cur.minor ? "M" + r : "m" + r, lK = cur.minor ? "M" + mod(r + 8, 12) : "m" + mod(r + 4, 12);
      mirror = tonNear(rK, cur.cx, cur.cy); pPar = tonNear(pK, cur.cx, cur.cy); pLid = tonNear(lK, cur.cx, cur.cy);
      tri(pPar, MIR, 0.08, 1); tri(pLid, MIR, 0.08, 1); tri(mirror, MIR, 0.28, 2);
    }
    /* progresión: recorrido entre triángulos */
    x.setLineDash([4 * d, 4 * d]); x.strokeStyle = theme.muted; x.lineWidth = d;
    for (k = 0; k < n; k++) {
      var p1 = path[k], p2 = path[(k + 1) % n]; if (!p1 || !p2 || n < 2 || p1 === p2) continue;
      var s1 = scr([p1.cx, p1.cy]), s2 = scr([p2.cx, p2.cy]); x.beginPath(); x.moveTo(s1[0], s1[1]); x.lineTo(s2[0], s2[1]); x.stroke();
    }
    x.setLineDash([]);
    tri(cur, col.accent, 0.3, 2);
    /* eje del espejo: mediatriz de la arista compartida */
    var axisTxt = "";
    if (cur && mirror) {
      var sh = cur.pts.filter(function (p) { return mirror.pts.some(function (q) { return Math.abs(p[0] - q[0]) < 1e-6 && Math.abs(p[1] - q[1]) < 1e-6; }); });
      if (sh.length === 2) {
        var m = [(sh[0][0] + sh[1][0]) / 2, (sh[0][1] + sh[1][1]) / 2], ex = sh[1][0] - sh[0][0], ey = sh[1][1] - sh[0][1], L = Math.sqrt(ex * ex + ey * ey), nx = -ey / L, ny = ex / L;
        var a1 = scr([m[0] - nx * 2.6, m[1] - ny * 2.6]), a2 = scr([m[0] + nx * 2.6, m[1] + ny * 2.6]);
        x.setLineDash([6 * d, 4 * d]); x.strokeStyle = MIR; x.lineWidth = 1.5 * d; x.beginPath(); x.moveTo(a1[0], a1[1]); x.lineTo(a2[0], a2[1]); x.stroke(); x.setLineDash([]);
      }
      var ax = cur.minor ? [mod(cur.root + 5, 12), mod(cur.root + 11, 12)] : [mod(cur.root + 2, 12), mod(cur.root + 8, 12)];
      axisTxt = noteLabel(ax[0]) + "–" + noteLabel(ax[1]);
    }
    var inCh = {}; info.pcs.forEach(function (pc) { inCh[pc] = true; });
    var mir = {}; if (mirror) { var rr = mirror.root; [rr, rr + (mirror.minor ? 3 : 4), rr + 7].forEach(function (pc) { mir[mod(pc, 12)] = true; }); }
    x.font = (11 * d) + "px 'IBM Plex Mono', monospace"; x.textAlign = "center"; x.textBaseline = "middle";
    for (var i2 = -10; i2 <= 10; i2++) for (var j2 = -10; j2 <= 10; j2++) {
      var pp = scr(tonXY(i2, j2)), mg = 0.1 * S; if (pp[0] < mg * 0.4 || pp[0] > S - mg * 0.4 || pp[1] < mg || pp[1] > S - mg) continue;
      var pc = mod(7 * i2 + 4 * j2, 12), on = !!inScale[pc], ic = !!inCh[pc], im = !!mir[pc] && !ic, rad = (ic ? 0.21 : 0.17) * u;
      x.beginPath(); x.arc(pp[0], pp[1], rad, 0, Math.PI * 2);
      if (ic) { x.fillStyle = col.accent; x.fill(); } else if (on) { x.fillStyle = "rgba(255,255,255,0.80)"; x.fill(); } else { x.strokeStyle = col.line; x.lineWidth = d; x.stroke(); }
      if (im) { x.strokeStyle = MIR; x.lineWidth = 2 * d; x.beginPath(); x.arc(pp[0], pp[1], rad + 3 * d, 0, Math.PI * 2); x.stroke(); }
      if (pc === bass.root % 12) { x.strokeStyle = col.accent; x.lineWidth = 1.5 * d; x.beginPath(); x.arc(pp[0], pp[1], rad + 6 * d, 0, Math.PI * 2); x.stroke(); }
      x.fillStyle = (ic || on) ? "#000" : theme.muted; x.fillText(noteLabel(pc), pp[0], pp[1]);
    }
    function lab(t, s) { if (!t) return; var q = scr([t.cx, t.cy]); x.fillStyle = MIR; x.font = "600 " + (11 * d) + "px 'IBM Plex Mono', monospace"; x.fillText(s, q[0], q[1]); }
    lab(mirror, "R"); lab(pPar, "P"); lab(pLid, "L");
    x.fillStyle = "rgba(8,10,16,0.78)"; x.fillRect(0, 0, S * 0.46, S * 0.12); x.fillRect(0, S * 0.92, S, S * 0.08);
    x.textAlign = "left"; x.fillStyle = theme.fg; x.font = "600 " + (18 * d) + "px 'IBM Plex Mono', monospace"; x.fillText(info.name, 0.04 * S, 0.05 * S);
    x.fillStyle = theme.muted; x.font = (12 * d) + "px 'IBM Plex Mono', monospace"; x.fillText(info.num + " · " + tr(pg.g), 0.04 * S, 0.092 * S);
    x.textAlign = "center";
    if (cur && mirror) {
      var mname = noteLabel(mirror.root) + (mirror.minor ? "m" : "");
      x.fillStyle = MIR; x.fillText(tr("Espejo (relativo)") + ": " + mname + " · " + tr("eje del tritono") + " " + axisTxt, cx, S * 0.955);
    } else { x.fillStyle = theme.muted; x.fillText(tr("Acorde disminuido: sin espejo"), cx, S * 0.955); }
  }
  /* ---------- Vistas por ciclos de intervalos: rayos, hexágonos y toro (PROPUESTO) ---------- */
  var IVC = ["#ffffff", "#c9a24a", "#e0bf6a", "#4f86d6", "#7aa8ea", "#6fae6a", "#d9603b"];
  function ivColor(rel) { rel = mod(rel, 12); return IVC[Math.min(rel, 12 - rel)]; }
  function theoryCtx(chordIdx) {
    var pg = progOf(bass.prog), inScale = {}, inCh = {}, info = chordInfo(chordIdx >= 0 ? chordIdx : 0);
    SCALES[pg.sc].forEach(function (v) { inScale[(bass.root + v) % 12] = true; });
    info.pcs.forEach(function (pc) { inCh[pc] = true; });
    return { pg: pg, inScale: inScale, inCh: inCh, info: info };
  }
  function theoryHead(x, S, d, tc) {
    x.textAlign = "left"; x.textBaseline = "middle"; x.fillStyle = theme.fg; x.font = "600 " + (18 * d) + "px 'IBM Plex Mono', monospace"; x.fillText(tc.info.name, 0.04 * S, 0.05 * S);
    x.fillStyle = theme.muted; x.font = (12 * d) + "px 'IBM Plex Mono', monospace"; x.fillText(tc.info.num + " · " + tr(tc.pg.g), 0.04 * S, 0.092 * S);
    if (bass.neg) { x.textAlign = "right"; x.fillStyle = "#7aa2ff"; x.fillText(tr("Espejo activo"), 0.96 * S, 0.05 * S); }
    x.textAlign = "center";
  }
  function theoryShape(x, px, py, rad, hex) {
    x.beginPath();
    if (!hex) { x.arc(px, py, rad, 0, Math.PI * 2); return; }
    for (var k = 0; k < 6; k++) { var a = Math.PI / 6 + k * Math.PI / 3; if (k) x.lineTo(px + rad * Math.cos(a), py + rad * Math.sin(a)); else x.moveTo(px + rad * Math.cos(a), py + rad * Math.sin(a)); }
    x.closePath();
  }
  function theoryDot(x, d, col, px, py, rad, pc, tc, fs, hex) {
    var rel = mod(pc - bass.root, 12), on = !!tc.inScale[pc], ic = !!tc.inCh[pc];
    theoryShape(x, px, py, rad, hex); x.globalAlpha = ic ? 1 : (on ? 0.72 : 0.16); x.fillStyle = ivColor(rel); x.fill(); x.globalAlpha = 1;
    if (ic) { x.strokeStyle = "#ffffff"; x.lineWidth = 2 * d; x.stroke(); }
    if (rel === 0) { theoryShape(x, px, py, rad + 3 * d, hex); x.strokeStyle = col.accent; x.lineWidth = 2 * d; x.stroke(); }
    x.fillStyle = (on || ic) ? "#000" : theme.muted; x.font = fs + "px 'IBM Plex Mono', monospace"; x.textAlign = "center"; x.textBaseline = "middle"; x.fillText(noteLabel(pc), px, py);
    theoryHits.push({ x: px, y: py, r: Math.max(rad * 1.15, 10 * d), pc: pc });
  }
  function drawRays(x, S, d, col, chordIdx) {
    var tc = theoryCtx(chordIdx), cx = S / 2, cy = S * 0.55, R = S * 0.38, ORD = [6, 5, 4, 3, 2, 1, -1, -2, -3, -4, -5], rad = S * 0.021, i, j;
    theoryHead(x, S, d, tc);
    ORD.forEach(function (s, idx) {
      var a = -Math.PI / 2 + idx * 2 * Math.PI / ORD.length;
      x.strokeStyle = ivColor(s); x.globalAlpha = 0.5; x.lineWidth = d; x.beginPath(); x.moveTo(cx, cy); x.lineTo(cx + R * Math.cos(a), cy + R * Math.sin(a)); x.stroke(); x.globalAlpha = 1;
      x.fillStyle = theme.muted; x.font = (10 * d) + "px 'IBM Plex Mono', monospace"; x.textAlign = "center"; x.textBaseline = "middle";
      x.fillText(s === 6 ? "6" : (s > 0 ? "+" + s : "−" + (-s)), cx + (R + 0.055 * S) * Math.cos(a), cy + (R + 0.055 * S) * Math.sin(a));
    });
    ORD.forEach(function (s, idx) {
      var a = -Math.PI / 2 + idx * 2 * Math.PI / ORD.length, n = s === 6 ? 1 : 6;
      for (j = 1; j <= n; j++) {
        var rj = (s === 6 ? 3 : j) / 6 * R;
        theoryDot(x, d, col, cx + rj * Math.cos(a), cy + rj * Math.sin(a), rad, mod(bass.root + s * j, 12), tc, 9 * d, false);
      }
    });
    theoryDot(x, d, col, cx, cy, rad * 1.35, bass.root % 12, tc, 11 * d, false);
  }
  function drawHex(x, S, d, col, chordIdx) {
    var tc = theoryCtx(chordIdx), u = S * 0.125, i0 = mod(7 * bass.root, 12), c0, cx = S / 2, cy = S * 0.55, hr = u * 0.56, i, j;
    if (i0 > 6) i0 -= 12;
    c0 = tonXY(i0, 0);
    theoryHead(x, S, d, tc);
    for (i = -14; i <= 14; i++) for (j = -14; j <= 14; j++) {
      var p = tonXY(i, j), px = cx + (p[0] - c0[0]) * u, py = cy + (p[1] - c0[1]) * u;
      if (px < hr || px > S - hr || py < S * 0.13 || py > S - hr) continue;
      theoryDot(x, d, col, px, py, hr, mod(7 * i + 4 * j, 12), tc, 13 * d, true);
    }
  }
  function drawTorus(x, S, d, col, chordIdx) {
    var tc = theoryCtx(chordIdx), t = performance.now() / 1000, cx = S / 2, cy = S * 0.56, Rm = S * 0.27, rm = S * 0.12, ry = t * 0.35, rx = 0.95;
    var cyw = Math.cos(ry), syw = Math.sin(ry), cxr = Math.cos(rx), sxr = Math.sin(rx), k, m;
    theoryHead(x, S, d, tc);
    function P(th, ph) {
      var X = (Rm + rm * Math.cos(ph)) * Math.cos(th), Y = (Rm + rm * Math.cos(ph)) * Math.sin(th), Z = rm * Math.sin(ph);
      var X1 = X * cyw - Y * syw, Y1 = X * syw + Y * cyw, Y2 = Y1 * cxr - Z * sxr, Z2 = Y1 * sxr + Z * cxr, sc = 3.6 * Rm / (3.6 * Rm - Z2);
      return { x: cx + X1 * sc, y: cy + Y2 * sc, z: Z2, s: sc };
    }
    x.strokeStyle = col.line; x.lineWidth = d; x.globalAlpha = 0.55;
    for (k = 0; k < 24; k++) { x.beginPath(); for (m = 0; m <= 36; m++) { var q = P(k / 24 * 2 * Math.PI, m / 36 * 2 * Math.PI); if (m) x.lineTo(q.x, q.y); else x.moveTo(q.x, q.y); } x.stroke(); }
    for (k = 0; k < 12; k++) { x.beginPath(); for (m = 0; m <= 60; m++) { var q2 = P(m / 60 * 2 * Math.PI, k / 12 * 2 * Math.PI); if (m) x.lineTo(q2.x, q2.y); else x.moveTo(q2.x, q2.y); } x.stroke(); }
    x.globalAlpha = 1;
    x.strokeStyle = IVC[2]; x.lineWidth = 2 * d; x.beginPath();
    for (m = 0; m <= 240; m++) { var q3 = P(m / 240 * 6 * Math.PI, m / 240 * 2 * Math.PI); if (m) x.lineTo(q3.x, q3.y); else x.moveTo(q3.x, q3.y); }
    x.stroke();
    var pts = [];
    for (var pc = 0; pc < 12; pc++) { var ii = mod(7 * pc, 12), q4 = P(2 * Math.PI * ((ii % 4) / 4), 2 * Math.PI * ii / 12); q4.pc = pc; pts.push(q4); }
    var ch = tc.info.pcs.map(function (pc) { return pts[mod(pc, 12)]; });
    x.strokeStyle = "#ffffff"; x.lineWidth = 2 * d; x.beginPath(); x.moveTo(ch[0].x, ch[0].y); x.lineTo(ch[1].x, ch[1].y); x.lineTo(ch[2].x, ch[2].y); x.closePath(); x.stroke();
    pts.sort(function (a, b) { return a.z - b.z; });
    pts.forEach(function (q5) { theoryDot(x, d, col, q5.x, q5.y, S * 0.026 * q5.s, q5.pc, tc, 10 * d * q5.s, false); });
  }
  /* ---------- Lissajous: razón de cada intervalo del acorde; la figura gira según su desviación de la razón pura ---------- */
  var LRAT = { 2: [9, 8], 3: [6, 5], 4: [5, 4], 5: [4, 3], 6: [45, 32], 7: [3, 2], 8: [8, 5] };
  function lissFig(x, ox, oy, h, n1, n2, d, col, t, big) {
    var semis = n2 - n1, rt = LRAT[semis] || [1, 1], a = rt[0], b = rt[1];
    var r = tunedFreq(n2) / tunedFreq(n1), eps = r / (a / b) - 1; if (Math.abs(eps) < 1e-7) eps = 0; var cents = 1200 * Math.log(1 + eps) / Math.LN2;
    var ph = 0.6 + 2 * Math.PI * 120 * eps * t, N = Math.min(2600, 80 * Math.max(a, b) + 240), i;
    x.strokeStyle = col.line; x.lineWidth = d; x.strokeRect(ox - h, oy - h, 2 * h, 2 * h);
    x.strokeStyle = Math.abs(cents) < 0.05 ? col.accent : "#ffffff"; x.lineWidth = (big ? 2 : 1.5) * d; x.beginPath();
    for (i = 0; i <= N; i++) { var th = i / N * 2 * Math.PI, px = ox + Math.sin(b * th) * h * 0.94, py = oy + Math.sin(a * th + ph) * h * 0.94; if (i) x.lineTo(px, py); else x.moveTo(px, py); }
    x.stroke();
    return { txt: a + ":" + b, cents: (cents >= 0 ? "+" : "") + cents.toFixed(1) + "¢" };
  }
  function drawLiss(x, S, d, col, chordIdx) {
    var ci = chordIdx >= 0 ? chordIdx : 0, info = chordInfo(ci), t = performance.now() / 1000;
    var n1 = 48 + info.pcs[0], n2 = n1 + mod(info.pcs[1] - info.pcs[0], 12), n3 = n1 + mod(info.pcs[2] - info.pcs[0], 12);
    x.textBaseline = "middle"; x.textAlign = "left"; x.fillStyle = theme.fg; x.font = "600 " + (18 * d) + "px 'IBM Plex Mono', monospace"; x.fillText(info.name, 0.04 * S, 0.05 * S);
    x.textAlign = "right"; x.fillStyle = theme.muted; x.font = (12 * d) + "px 'IBM Plex Mono', monospace";
    x.fillText(tr("Temperamento") + ": " + (bass.tun === "just" ? tr("Justo") : tr("Igual")), 0.96 * S, 0.05 * S);
    x.textAlign = "center";
    var main = lissFig(x, S * 0.5, S * 0.36, S * 0.22, n1, n3, d, col, t, true);
    x.fillStyle = theme.fg; x.font = "600 " + (12 * d) + "px 'IBM Plex Mono', monospace"; x.fillText(tr("Raíz–5ª") + " " + main.txt + " · " + main.cents, S * 0.5, S * 0.625);
    var s1 = lissFig(x, S * 0.27, S * 0.79, S * 0.11, n1, n2, d, col, t, false), s2 = lissFig(x, S * 0.73, S * 0.79, S * 0.11, n2, n3, d, col, t, false);
    x.font = (11 * d) + "px 'IBM Plex Mono', monospace"; x.fillStyle = theme.muted;
    x.fillText(tr("Raíz–3ª") + " " + s1.txt, S * 0.27, S * 0.925); x.fillText(s1.cents, S * 0.27, S * 0.965);
    x.fillText(tr("3ª–5ª") + " " + s2.txt, S * 0.73, S * 0.925); x.fillText(s2.cents, S * 0.73, S * 0.965);
  }
  function theoryTick(now) {
    var cv0 = $("bCircle").value; if (cv0 === "liss" || cv0 === "torus") bassDirty = true;
    var ci = -1;
    if (state.playing && bass.on && ctx) ci = chordIdxAt(Math.floor(curPhase(now)));
    var key = ci + "|" + bass.prog + "|" + bass.root + "|" + $("bCircle").value;
    if (!bassDirty && key === tLastKey) return;
    if (key !== tLastKey && ci >= 0) showBassInfo();
    bassDirty = false; tLastKey = key; drawTheory(ci);
  }
  /* Dial del bajo: un anillo por grado de la escala (fuera: octava; dentro: raíz del acorde) */
  function drawBassDial(now) {
    var x = gB, G = geom(), c = G.c, n = bass.steps, playing = state.playing && ctx;
    x.setTransform(dpr, 0, 0, dpr, 0, 0); x.clearRect(0, 0, W, W);
    var cyc = playing ? Math.floor(curPhase(now)) : 0, ci = chordIdxAt(cyc), info = chordInfo(ci), pg = info.pg, col = cssNow();
    x.font = "10px 'IBM Plex Mono', monospace"; x.textBaseline = "middle"; x.textAlign = "left";
    for (var i = 0; i < 8; i++) {
      var deg = 7 - i, r = G.radius(i), tri = deg === 0 || deg === 2 || deg === 4 || deg === 7, tc = state.tracks[i].color;
      x.strokeStyle = rgba(tc, tri ? 0.6 : 0.2); x.lineWidth = tri ? 1.6 : 1; x.beginPath(); x.arc(c, c, r, 0, Math.PI * 2); x.stroke();
      for (var s2 = 0; s2 < n; s2++) { var aa = ang(s2, n); x.fillStyle = rgba(tc, 0.28); x.beginPath(); x.arc(c + r * Math.cos(aa), c + r * Math.sin(aa), 2, 0, Math.PI * 2); x.fill(); }
      x.fillStyle = theme.muted; x.fillText(noteLabel(bass.root + degSemi(pg, info.deg + deg)), c + 6, c - r - 1);
    }
    var pts = [], curStep = playing ? Math.floor(mod(curPhase(now) * n, n)) : -1;
    for (var s = 0; s < n; s++) {
      var st = bass.base[s]; if (!st) continue;
      var dg = Math.max(0, Math.min(7, bass.deg[s] || 0)), ri = 7 - dg, rr = G.radius(ri), an = ang(s, n), px = c + rr * Math.cos(an), py = c + rr * Math.sin(an);
      pts.push([px, py, ri, st, s]);
    }
    if (pts.length > 1) { x.strokeStyle = rgba("#ffffff", 0.18); x.lineWidth = 1.2; x.beginPath(); pts.forEach(function (q, k) { if (k) x.lineTo(q[0], q[1]); else x.moveTo(q[0], q[1]); }); x.closePath(); x.stroke(); }
    pts.forEach(function (q) {
      var tc = state.tracks[q[2]].color, rad = q[3] === 2 ? 9 : 7;
      x.fillStyle = tc; x.beginPath(); x.arc(q[0], q[1], rad, 0, Math.PI * 2); x.fill();
      if (q[3] === 2) { x.strokeStyle = theme.fg; x.lineWidth = 2; x.stroke(); }
      if (q[4] === curStep) { x.strokeStyle = theme.fg; x.lineWidth = 2.5; x.beginPath(); x.arc(q[0], q[1], rad + 5, 0, Math.PI * 2); x.stroke(); }
    });
    if (playing) {
      var pa = -Math.PI / 2 + mod(curPhase(now), 1) * Math.PI * 2;
      x.strokeStyle = rgba("#ffffff", 0.45); x.lineWidth = 1.5; x.beginPath(); x.moveTo(c, c); x.lineTo(c + (G.outer + 10) * Math.cos(pa), c + (G.outer + 10) * Math.sin(pa)); x.stroke();
    }
    x.textAlign = "center"; x.fillStyle = theme.fg; x.font = "600 " + Math.round(W * 0.05) + "px 'IBM Plex Mono', monospace"; x.fillText(info.name, c, c - 6);
    x.fillStyle = theme.muted; x.font = Math.round(W * 0.026) + "px 'IBM Plex Mono', monospace"; x.fillText(info.num, c, c + W * 0.035);
  }
  function renderBassGrid() {
    var G = $("bGrid"); G.innerHTML = ""; bGridEls = []; bCurIdx = -1;
    for (var i = 0; i < bass.steps; i++) {
      (function (i) {
        var b = document.createElement("button"); b.type = "button"; b.className = "bstep" + (i % 4 === 0 ? " beat" : "");
        b.dataset.s = String(bass.base[i] || 0); b.textContent = String(i + 1);
        b.addEventListener("click", function () { bass.base[i] = ((bass.base[i] || 0) + 1) % 3; b.dataset.s = String(bass.base[i]); bass.pat = ""; $("bPat").value = ""; });
        G.appendChild(b); bGridEls.push(b);
      })(i);
    }
  }
  function resizeBass(n) {
    var old = bass.base.slice(), od = bass.deg.slice(); bass.steps = n; bass.base = []; bass.deg = [];
    for (var i = 0; i < n; i++) { bass.base.push(i < old.length ? old[i] : 0); bass.deg.push(i < od.length ? od[i] : 0); }
    resyncBass(); renderBassGrid();
  }
  function resyncBass() { if (ctx && state.playing) bass.nextK = Math.ceil(curPhase(ctx.currentTime + 0.01) * bass.steps); }
  function applyBassPat(id) {
    if (!id) return;
    var n = bass.steps, b = [], i;
    if (id === "bombo") {
      var t = null; state.tracks.forEach(function (x) { if (x.id === "bombo") t = x; });
      if (!t) return;
      n = t.steps; for (i = 0; i < n; i++) b.push(t.base[mod(i - t.rot, t.steps)] ? 1 : 0);
      if (b[0]) b[0] = 2;
    } else {
      var d = BPATS[id]; if (!d) return;
      for (i = 0; i < n; i++) b.push(0);
      d.p.forEach(function (p) { if (p - 1 < n) b[p - 1] = 1; });
      d.a.forEach(function (p) { if (p - 1 < n && b[p - 1]) b[p - 1] = 2; });
    }
    bass.steps = n; bass.base = b; bass.deg = b.map(function () { return 0; }); bass.pat = id;
    if (BPATS[id] && BPATS[id].g) Object.keys(BPATS[id].g).forEach(function (k) { if (+k - 1 < n) bass.deg[+k - 1] = BPATS[id].g[k]; }); $("bSteps").value = String(n);
    resyncBass(); renderBassGrid();
  }
  function bassData() {
    return { on: bass.on, root: bass.root, oct: bass.oct, prog: bass.prog, cpc: bass.cpc, steps: bass.steps, base: bass.base.slice(), deg: bass.deg.slice(), acc: bass.acc, wave: bass.wave,
      cut: bass.cut, res: bass.res, env: bass.env, dec: bass.dec, glide: bass.glide, vol: bass.vol, ch: bass.ch, pat: bass.pat, tun: bass.tun, neg: bass.neg };
  }
  function bassSyncUI() {
    $("bOn").checked = bass.on; $("bRoot").value = String(bass.root); $("bOct").value = String(bass.oct); $("bProg").value = bass.prog; $("bCpc").value = String(bass.cpc);
    $("tMode").value = bass.tun; $("tNeg").checked = !!bass.neg; $("bSteps").value = String(bass.steps); $("bAcc").value = bass.acc; $("bWave").value = bass.wave; $("bPat").value = bass.pat || "";
    $("bCut").value = Math.round(bass.cut * 100); $("bRes").value = Math.round(bass.res * 100); $("bEnv").value = Math.round(bass.env * 100);
    $("bDec").value = Math.round(bass.dec * 100); $("bGlide").value = Math.round(bass.glide * 100); $("bVol").value = Math.round(bass.vol * 100); $("bCh").value = String(bass.ch);
    if (bass.g) bass.g.gain.value = bass.vol * 0.7;
    renderBassGrid(); showBassInfo();
  }
  function setBass(o) {
    if (!o || typeof o !== "object") return;
    function nz(v, lo, hi, d) { v = +v; return v >= lo && v <= hi ? v : d; }
    bass.on = !!o.on; bass.root = nz(o.root, 0, 11, 9) | 0; bass.oct = nz(o.oct, 1, 3, 2) | 0;
    bass.prog = progOf(o.prog).id; bass.cpc = [1, 2, 4].indexOf(+o.cpc) >= 0 ? +o.cpc : 1;
    bass.steps = [8, 12, 16, 24, 32].indexOf(+o.steps) >= 0 ? +o.steps : 16;
    bass.base = []; bass.deg = [];
    for (var i = 0; i < bass.steps; i++) { bass.base.push(Array.isArray(o.base) ? nz(o.base[i], 0, 2, 0) | 0 : 0); bass.deg.push(Array.isArray(o.deg) ? nz(o.deg[i], 0, 7, 0) | 0 : 0); }
    bass.acc = o.acc === "fifth" ? "fifth" : "oct"; bass.wave = ["saw", "sqr", "sub"].indexOf(o.wave) >= 0 ? o.wave : "saw";
    bass.cut = nz(o.cut, 0, 1, 0.45); bass.res = nz(o.res, 0, 1, 0.3); bass.env = nz(o.env, 0, 1, 0.6); bass.dec = nz(o.dec, 0.05, 1, 0.35);
    bass.glide = nz(o.glide, 0, 1, 0); bass.vol = nz(o.vol, 0, 1, 0.8); bass.ch = nz(o.ch, 0, 15, 1) | 0; bass.pat = o.pat || ""; bass.tun = o.tun === "just" ? "just" : "eq"; bass.neg = !!o.neg;
    bassSyncUI(); resyncBass();
  }

  /* ---------- Arpegiador (PROPUESTO: usa la progresión y la tónica del bajo) ---------- */
  var ARHY = { all: [1], cor: [1, 0], off: [0, 1], sinc: [1, 0, 1, 1, 0, 1, 0, 1], gal: [1, 0, 1, 1] };
  var ARP_PRESETS = [
    { id: "clas", n: "Clásico ascendente", mode: "up", chord: "tri", steps: 16, oct: 2, base: 3, rhy: "all", gate: 0.5, wave: "saw", cut: 0.5, res: 0.2, env: 0.5, dec: 0.3, vol: 0.6 },
    { id: "tran", n: "Trance en subida", mode: "ud", chord: "sev", steps: 16, oct: 2, base: 3, rhy: "all", gate: 0.4, wave: "sqr", cut: 0.6, res: 0.3, env: 0.6, dec: 0.25, vol: 0.55 },
    { id: "lat", n: "Latino sincopado", mode: "up", chord: "tri", steps: 16, oct: 2, base: 3, rhy: "sinc", gate: 0.45, wave: "tri", cut: 0.55, res: 0.15, env: 0.4, dec: 0.3, vol: 0.65 },
    { id: "des", n: "Descendente suave", mode: "down", chord: "tri", steps: 8, oct: 2, base: 4, rhy: "all", gate: 0.8, wave: "tri", cut: 0.4, res: 0.1, env: 0.3, dec: 0.5, vol: 0.6 },
    { id: "ale", n: "Aleatorio brillante", mode: "rand", chord: "sev", steps: 16, oct: 3, base: 3, rhy: "all", gate: 0.3, wave: "sqr", cut: 0.65, res: 0.3, env: 0.5, dec: 0.2, vol: 0.5 },
    { id: "tre", n: "Tresillos", mode: "up", chord: "tri", steps: 12, oct: 2, base: 3, rhy: "all", gate: 0.5, wave: "saw", cut: 0.5, res: 0.2, env: 0.5, dec: 0.3, vol: 0.6 },
    { id: "tens", n: "Tritono tenso", mode: "alt", chord: "dim", steps: 16, oct: 2, base: 3, rhy: "gal", gate: 0.3, wave: "sqr", cut: 0.5, res: 0.45, env: 0.6, dec: 0.25, vol: 0.5 },
    { id: "pow", n: "Quintas rodantes", mode: "up", chord: "pow", steps: 16, oct: 3, base: 3, rhy: "all", gate: 0.35, wave: "saw", cut: 0.45, res: 0.25, env: 0.5, dec: 0.25, vol: 0.55 }
  ];
  var arp = { on: false, mode: "up", cyc: 5, chord: "tri", steps: 16, oct: 2, base: 3, rhy: "all", gate: 0.5, wave: "saw", cut: 0.5, res: 0.25, env: 0.5, dec: 0.3, vol: 0.6, ch: 2, nextK: 0, g: null, pre: "" };
  function arpNotes(cyc) {
    var pg = progOf(bass.prog), r = pg.d[chordIdxAt(cyc)], root = 12 * (arp.base + 1) + bass.root;
    var chrom = { dim: [0, 3, 6], dim7: [0, 3, 6, 9], trit: [0, 6] }[arp.chord], out = [];
    if (arp.mode === "cyc") {
      var rt0 = root + degSemi(pg, r), cn = { 1: 12, 2: 6, 3: 4, 4: 3, 5: 12, 6: 2 }[arp.cyc] || 12;
      for (var o0 = 0; o0 < arp.oct; o0++) for (var i0 = 0; i0 < cn; i0++) out.push(rt0 + mod(arp.cyc * i0, 12) + 12 * o0);
      return out;
    }
    if (chrom) { var rt = root + degSemi(pg, r); for (var o2 = 0; o2 < arp.oct; o2++) chrom.forEach(function (s) { out.push(rt + s + 12 * o2); }); return out; }
    var degs = { tri: [0, 2, 4], sev: [0, 2, 4, 6], pow: [0, 4], sus: [0, 3, 4], add9: [0, 2, 4, 8] }[arp.chord] || [0, 2, 4];
    for (var o = 0; o < arp.oct; o++) degs.forEach(function (d) { out.push(root + degSemi(pg, r + d) + 12 * o); });
    return out;
  }
  function arpNoteAt(cyc, kk) { return negNote(arpNoteRaw(cyc, kk)); }
  function arpNoteRaw(cyc, kk) {
    var n = arpNotes(cyc), L = n.length, m = arp.mode, seq, i;
    if (m === "rand") return n[((Math.imul(kk + 1, 2654435761) ^ Math.imul(cyc + 7, 40503)) >>> 0) % L];
    if (m === "down") seq = n.slice().reverse();
    else if (m === "ud") seq = n.concat(n.slice(1, -1).reverse());
    else if (m === "alt") { seq = []; for (i = 0; i < L; i++) seq.push(i % 2 === 0 ? n[i >> 1] : n[L - 1 - (i >> 1)]); }
    else seq = n;
    return seq[kk % seq.length];
  }
  function playArp(when, note, dur, acc) {
    if (!ctx || !arp.g) return;
    var at = Math.max(when, ctx.currentTime), f = tunedFreq(note);
    var o = ctx.createOscillator(); o.type = arp.wave === "sqr" ? "square" : (arp.wave === "tri" ? "triangle" : "sawtooth");
    var flt = ctx.createBiquadFilter(); flt.type = "lowpass"; flt.Q.value = 0.5 + arp.res * 12;
    var base = 200 * Math.pow(2, arp.cut * 5), peak = Math.min(14000, base * Math.pow(2, arp.env * 3.5 * (acc ? 1.25 : 1))), d = 0.04 + arp.dec * 0.5;
    flt.frequency.setValueAtTime(peak, at); flt.frequency.exponentialRampToValueAtTime(Math.max(60, base), at + d);
    var amp = ctx.createGain(), lv = acc ? 1 : 0.75;
    amp.gain.setValueAtTime(0.0001, at); amp.gain.linearRampToValueAtTime(lv, at + 0.004);
    amp.gain.setValueAtTime(lv, at + Math.max(0.006, dur)); amp.gain.exponentialRampToValueAtTime(0.0001, at + dur + 0.05 + arp.dec * 0.2);
    o.frequency.setValueAtTime(f, at);
    o.connect(flt); flt.connect(amp); amp.connect(arp.g);
    o.start(at); o.stop(at + dur + 0.4);
  }
  function fireArp(when, kk, cyc) {
    var pat = ARHY[arp.rhy] || [1]; if (!pat[kk % pat.length]) return;
    var note = arpNoteAt(cyc, kk) & 127, dur = Math.max(0.03, cycleDur() / arp.steps * arp.gate), acc = kk % 4 === 0;
    if (midi.local && ctx) playArp(when, note, dur, acc);
    sendAt([0x90 | arp.ch, note, acc ? 108 : 86], when);
    sendAt([0x80 | arp.ch, note, 0], when + dur);
  }
  function arpFeed(limitPhase, now, lookahead) {
    if (lookahead) {
      while (arp.nextK / arp.steps < sch.cycle + 1 - 1e-9 && timeAt(arp.nextK / arp.steps) < now + LOOK) {
        var when = timeAt(arp.nextK / arp.steps);
        if (when >= now - 0.02 && arp.on) fireArp(Math.max(when, now), mod(arp.nextK, arp.steps), Math.floor(arp.nextK / arp.steps));
        arp.nextK++;
      }
    } else {
      while (arp.nextK / arp.steps <= limitPhase + 1e-9) {
        if (arp.on) fireArp(now, mod(arp.nextK, arp.steps), Math.floor(arp.nextK / arp.steps));
        arp.nextK++;
      }
    }
  }
  function resyncArp() { if (ctx && state.playing) arp.nextK = Math.ceil(curPhase(ctx.currentTime + 0.01) * arp.steps); }
  function arpData() {
    return { on: arp.on, mode: arp.mode, cyc: arp.cyc, chord: arp.chord, steps: arp.steps, oct: arp.oct, base: arp.base, rhy: arp.rhy, gate: arp.gate, wave: arp.wave,
      cut: arp.cut, res: arp.res, env: arp.env, dec: arp.dec, vol: arp.vol, ch: arp.ch, pre: arp.pre };
  }
  function arpSyncUI() {
    $("aOn").checked = arp.on; $("aMode").value = arp.mode; $("aCyc").value = String(arp.cyc); $("aChord").value = arp.chord; $("aSteps").value = String(arp.steps); $("aOct").value = String(arp.oct);
    $("aBase").value = String(arp.base); $("aRhy").value = arp.rhy; $("aGate").value = Math.round(arp.gate * 100); $("aWave").value = arp.wave;
    $("aCut").value = Math.round(arp.cut * 100); $("aRes").value = Math.round(arp.res * 100); $("aEnv").value = Math.round(arp.env * 100);
    $("aDec").value = Math.round(arp.dec * 100); $("aVol").value = Math.round(arp.vol * 100); $("aCh").value = String(arp.ch); $("aPre").value = arp.pre || "";
    if (arp.g) arp.g.gain.value = arp.vol * 0.45;
  }
  function setArp(o) {
    if (!o || typeof o !== "object") return;
    function nz(v, lo, hi, d) { v = +v; return v >= lo && v <= hi ? v : d; }
    function pk(v, list, d) { return list.indexOf(v) >= 0 ? v : d; }
    arp.on = !!o.on; arp.mode = pk(o.mode, ["up", "down", "ud", "alt", "rand", "cyc"], "up"); arp.cyc = pk(+o.cyc, [1, 2, 3, 4, 5, 6], 5); arp.chord = pk(o.chord, ["tri", "sev", "pow", "sus", "add9", "dim", "dim7", "trit"], "tri");
    arp.steps = [8, 12, 16, 24, 32].indexOf(+o.steps) >= 0 ? +o.steps : 16; arp.oct = nz(o.oct, 1, 3, 2) | 0; arp.base = nz(o.base, 2, 5, 3) | 0;
    arp.rhy = ARHY[o.rhy] ? o.rhy : "all"; arp.gate = nz(o.gate, 0.1, 1, 0.5); arp.wave = pk(o.wave, ["saw", "sqr", "tri"], "saw");
    arp.cut = nz(o.cut, 0, 1, 0.5); arp.res = nz(o.res, 0, 1, 0.25); arp.env = nz(o.env, 0, 1, 0.5); arp.dec = nz(o.dec, 0.05, 1, 0.3);
    arp.vol = nz(o.vol, 0, 1, 0.6); arp.ch = nz(o.ch, 0, 15, 2) | 0; arp.pre = o.pre || "";
    arpSyncUI(); resyncArp();
  }
  function arpPreset(id, on) {
    var p = null; ARP_PRESETS.forEach(function (x) { if (x.id === id) p = x; });
    if (!p) return;
    var d = arpData(); Object.keys(p).forEach(function (k) { if (k !== "n") d[k] = p[k]; });
    d.pre = id; d.on = on !== false; setArp(d);
  }
  (function buildArpUI() {
    var pe = document.createElement("option"); pe.value = ""; pe.textContent = tr("Personalizado"); $("aPre").appendChild(pe);
    ARP_PRESETS.forEach(function (p) { var o = document.createElement("option"); o.value = p.id; o.textContent = tr(p.n); $("aPre").appendChild(o); });
    for (var c = 1; c <= 16; c++) { var oc = document.createElement("option"); oc.value = String(c - 1); oc.textContent = String(c); $("aCh").appendChild(oc); }
    function cust() { arp.pre = ""; $("aPre").value = ""; }
    $("aOn").addEventListener("change", function () { arp.on = $("aOn").checked; resyncArp(); if (!arp.on) allNotesOff(); });
    $("aPre").addEventListener("change", function () { if ($("aPre").value) arpPreset($("aPre").value, true); else arp.pre = ""; });
    $("aMode").addEventListener("change", function () { arp.mode = $("aMode").value; cust(); });
    $("aCyc").addEventListener("change", function () { arp.cyc = +$("aCyc").value; cust(); });
    $("aChord").addEventListener("change", function () { arp.chord = $("aChord").value; cust(); });
    $("aSteps").addEventListener("change", function () { arp.steps = +$("aSteps").value; resyncArp(); cust(); });
    $("aOct").addEventListener("change", function () { arp.oct = +$("aOct").value; cust(); });
    $("aBase").addEventListener("change", function () { arp.base = +$("aBase").value; cust(); });
    $("aRhy").addEventListener("change", function () { arp.rhy = $("aRhy").value; cust(); });
    $("aGate").addEventListener("input", function () { arp.gate = +$("aGate").value / 100; cust(); });
    $("aWave").addEventListener("change", function () { arp.wave = $("aWave").value; cust(); });
    $("aCut").addEventListener("input", function () { arp.cut = +$("aCut").value / 100; cust(); });
    $("aRes").addEventListener("input", function () { arp.res = +$("aRes").value / 100; cust(); });
    $("aEnv").addEventListener("input", function () { arp.env = +$("aEnv").value / 100; cust(); });
    $("aDec").addEventListener("input", function () { arp.dec = +$("aDec").value / 100; cust(); });
    $("aVol").addEventListener("input", function () { arp.vol = +$("aVol").value / 100; if (arp.g) arp.g.gain.value = arp.vol * 0.45; });
    $("aCh").addEventListener("change", function () { allNotesOff(); arp.ch = +$("aCh").value; });
    arpSyncUI();
  })();
  function relabelArp() {
    Array.prototype.forEach.call($("aPre").options, function (o) { o.textContent = o.value === "" ? tr("Personalizado") : tr(ARP_PRESETS.filter(function (p) { return p.id === o.value; })[0].n); });
  }
  (function buildBassUI() {
    for (var i = 0; i < 12; i++) { var o = document.createElement("option"); o.value = String(i); o.textContent = tr(NOTE_ES[i]); $("bRoot").appendChild(o); }
    var gs = {}, ord = [];
    PROGS.forEach(function (pg) {
      if (!gs[pg.g]) { gs[pg.g] = document.createElement("optgroup"); gs[pg.g].label = tr(pg.g); ord.push(pg.g); }
      var op = document.createElement("option"); op.value = pg.id; op.textContent = pg.name; gs[pg.g].appendChild(op);
    });
    ord.forEach(function (g) { $("bProg").appendChild(gs[g]); });
    var pe = document.createElement("option"); pe.value = ""; pe.textContent = tr("Personalizado"); $("bPat").appendChild(pe);
    Object.keys(BPATS).forEach(function (k) { var o2 = document.createElement("option"); o2.value = k; o2.textContent = tr(BPATS[k].n); $("bPat").appendChild(o2); });
    var ob = document.createElement("option"); ob.value = "bombo"; ob.textContent = tr("Seguir al bombo"); $("bPat").appendChild(ob);
    for (var c = 1; c <= 16; c++) { var oc2 = document.createElement("option"); oc2.value = String(c - 1); oc2.textContent = String(c); $("bCh").appendChild(oc2); }
    $("bOn").addEventListener("change", function () { bass.on = $("bOn").checked; resyncBass(); if (!bass.on) allNotesOff(); });
    $("bRoot").addEventListener("change", function () { bass.root = +$("bRoot").value; showBassInfo(); });
    $("bOct").addEventListener("change", function () { bass.oct = +$("bOct").value; });
    $("bProg").addEventListener("change", function () { bass.prog = $("bProg").value; showBassInfo(); });
    $("bCpc").addEventListener("change", function () { bass.cpc = +$("bCpc").value; showBassInfo(); });
    $("bPat").addEventListener("change", function () { applyBassPat($("bPat").value); });
    $("bSteps").addEventListener("change", function () { resizeBass(+$("bSteps").value); });
    $("bAcc").addEventListener("change", function () { bass.acc = $("bAcc").value; });
    $("bWave").addEventListener("change", function () { bass.wave = $("bWave").value; });
    $("bCut").addEventListener("input", function () { bass.cut = +$("bCut").value / 100; });
    $("bRes").addEventListener("input", function () { bass.res = +$("bRes").value / 100; });
    $("bEnv").addEventListener("input", function () { bass.env = +$("bEnv").value / 100; });
    $("bDec").addEventListener("input", function () { bass.dec = +$("bDec").value / 100; });
    $("bGlide").addEventListener("input", function () { bass.glide = +$("bGlide").value / 100; });
    $("bVol").addEventListener("input", function () { bass.vol = +$("bVol").value / 100; if (bass.g) bass.g.gain.value = bass.vol * 0.7; });
    $("bCh").addEventListener("change", function () { allNotesOff(); bass.ch = +$("bCh").value; });
    $("tMode").addEventListener("change", function () { bass.tun = $("tMode").value; bassDirty = true; });
    bassSyncUI();
  })();
  function setView(v) {
    view = v === "bass" ? "bass" : "perc";
    cv.hidden = view === "bass"; cvB.hidden = view !== "bass";
    $("tabPerc").setAttribute("aria-selected", view === "perc" ? "true" : "false"); $("tabBass").setAttribute("aria-selected", view === "bass" ? "true" : "false");
    $("dialCap").textContent = view === "bass" ? tr("Bajo: cada anillo es un grado de la escala (fuera la octava, dentro la raíz del acorde). Toca un punto para poner la nota de ese paso; otra vez para acento; otra vez para quitarla.") : tr("Patrones: toca una letra para verla y editarla");
    lsSet("cc.view", view);
  }
  $("tabPerc").addEventListener("click", function () { setView("perc"); });
  $("tabBass").addEventListener("click", function () { setView("bass"); });
  cvB.addEventListener("pointerdown", function (e) {
    var r = cvB.getBoundingClientRect(), G = geom(), dx = e.clientX - r.left - G.c, dy = e.clientY - r.top - G.c, d = Math.sqrt(dx * dx + dy * dy), best = -1, bd = 1e9;
    for (var i = 0; i < 8; i++) { var dd = Math.abs(G.radius(i) - d); if (dd < bd) { bd = dd; best = i; } }
    if (best < 0 || bd > G.gap * 0.5) return;
    var a = Math.atan2(dy, dx) + Math.PI / 2; if (a < 0) a += Math.PI * 2;
    var n = bass.steps, step = Math.round(a / (Math.PI * 2) * n) % n, deg = 7 - best;
    if (bass.base[step] && (bass.deg[step] || 0) === deg) bass.base[step] = bass.base[step] === 1 ? 2 : 0;
    else { bass.base[step] = 1; bass.deg[step] = deg; }
    bass.pat = ""; $("bPat").value = ""; renderBassGrid(); bassDirty = true;
  });
  $("bCircle").addEventListener("change", function () {
    var v = $("bCircle").value; bassDirty = true;
    $("bTonNote").hidden = v !== "tonnetz"; $("bLissNote").hidden = v !== "liss"; $("bRayNote").hidden = v !== "rays"; $("bHexNote").hidden = v !== "hex"; $("bTorNote").hidden = v !== "torus";
  });
  $("tNeg").addEventListener("change", function () { bass.neg = $("tNeg").checked; bassDirty = true; });
  $("bTheory").addEventListener("pointerdown", function (e) {
    var c = $("bTheory"), rc = c.getBoundingClientRect(), k = c.width / rc.width, px = (e.clientX - rc.left) * k, py = (e.clientY - rc.top) * k, best = null, bd = 1e12;
    theoryHits.forEach(function (h) { var dd = (h.x - px) * (h.x - px) + (h.y - py) * (h.y - py); if (dd < h.r * h.r && dd < bd) { bd = dd; best = h; } });
    if (!best) return;
    $("bRoot").value = String(best.pc); $("bRoot").dispatchEvent(new Event("change"));
  });
  function relabelBass() {
    Array.prototype.forEach.call($("bRoot").options, function (o) { o.textContent = tr(NOTE_ES[+o.value]); });
    Array.prototype.forEach.call($("bProg").querySelectorAll("optgroup"), function (g, i) { var seen = []; PROGS.forEach(function (pg) { if (seen.indexOf(pg.g) < 0) seen.push(pg.g); }); g.label = tr(seen[i]); });
    Array.prototype.forEach.call($("bPat").options, function (o) { o.textContent = o.value === "" ? tr("Personalizado") : (o.value === "bombo" ? tr("Seguir al bombo") : tr(BPATS[o.value].n)); });
    relabelArp(); showBassInfo(); setView(view);
  }
  function bassPlayhead(now) {
    var idx = -1;
    if (state.playing && bass.on && ctx) idx = Math.floor(mod(curPhase(now) * bass.steps, bass.steps));
    if (idx === bCurIdx) return;
    if (bGridEls[bCurIdx]) bGridEls[bCurIdx].classList.remove("cur");
    if (bGridEls[idx]) bGridEls[idx].classList.add("cur");
    bCurIdx = idx;
  }

  /* ---------- Sesión (autoguardado) ---------- */
  var SKEY = "cc.session", sesLast = "", sesReady = false, sesSaved = null, sesBlock = false;
  function captureSession() {
    var o = capturePreset("sesión");
    o.master = state.vol; o.kitAll = ui.kitAll.value; o.sel = state.sel; o.scene = ui.scene.value;
    o.layout = { order: layout.order.slice(), bottom: layout.bottom.slice(), mode: layout.mode, skin: layout.skin,
      collapsed: blocksAll().filter(function (b) { return b.querySelector(":scope > .bb").hidden; }).map(idOf) };
    o.audio = audCapture();
    o.midi = { ch: midi.ch, vel: midi.vel, clock: midi.clockOut, local: midi.local, on: !!midi.access,
      outName: midi.out ? (midi.out.name || "") : (sesSaved && sesSaved.midi ? sesSaved.midi.outName : ""),
      inName: midi.inp ? (midi.inp.name || "") : (sesSaved && sesSaved.midi ? sesSaved.midi.inName : "") };
    return o;
  }
  function saveSession() {
    if (!sesReady || sesBlock) return;
    try { var j = JSON.stringify(captureSession()); if (j !== sesLast) { localStorage.setItem(SKEY, j); sesLast = j; } } catch (e) { /* sin almacenamiento */ }
  }
  function applyLayoutData(l) {
    if (!l) return;
    layout.order = (l.order || []).slice(); if (l.bottom) layout.bottom = l.bottom.slice();
    layout.mode = l.mode || "auto"; layout.skin = l.skin || "eclipse";
    applyOrder(layout.order, l.collapsed || []); applyMode(layout.mode); applySkin(layout.skin); saveLayout(); resize();
  }
  function applySessionExtras(o) {
    if (!o) return;
    if (o.sel >= 0 && o.sel < state.tracks.length) state.sel = o.sel;
    if (typeof o.master === "number") { state.vol = Math.max(0, Math.min(1, o.master)); }
    var m = o.midi || {};
    if (m.ch >= 0 && m.ch <= 15) { midi.ch = m.ch; ui.midiCh.value = String(m.ch); }
    if (m.vel >= 1 && m.vel <= 127) { midi.vel = m.vel; ui.midiVel.value = String(m.vel); ui.midiVelO.textContent = m.vel; }
    if (typeof m.clock === "boolean") { midi.clockOut = m.clock; ui.midiClock.checked = m.clock; }
    if (typeof m.local === "boolean") { midi.local = m.local; ui.midiLocal.checked = m.local; }
    if (o.kitAll && ui.kitAll.querySelector('option[value="' + String(o.kitAll).replace(/"/g, '\\"') + '"]')) ui.kitAll.value = o.kitAll;
  }
  function restoreSession() {
    var raw = lsGet(SKEY), o = null;
    try { o = raw ? JSON.parse(raw) : null; } catch (e) { o = null; }
    if (o && validPreset(o)) {
      sesSaved = o;
      applyPreset(o); applySessionExtras(o);
      if (o.layout) applyLayoutData(o.layout);
      if (o.audio) audRestore(o.audio);
      syncAll();
      if (o.midi && o.midi.on) connectMIDI();
    }
    sesReady = true; saveSession();
  }
  setInterval(saveSession, 2000);
  window.addEventListener("pagehide", saveSession);
  document.addEventListener("visibilitychange", function () { if (document.hidden) saveSession(); });
  $("sesReset").addEventListener("click", function () {
    sesBlock = true; try { localStorage.removeItem(SKEY); } catch (e) { /* nada */ }
    location.reload();
  });

  /* ---------- Generativo, modulación y MIDI por pista (generativo) ---------- */
  var EL2_CC = { 7: "Level", 10: "Pan", 71: "Resonance", 72: "EG Release", 73: "EG Attack", 74: "Cutoff", 80: "Osc Pitch", 81: "Osc Glide", 82: "Osc Edit", 83: "Filter EG Int", 85: "Mod Depth", 86: "Mod Speed", 87: "Insert FX Edit", 102: "TouchPad X", 103: "TouchPad Y", 104: "IFX On", 105: "MFX Send", 106: "TouchPad On/Off" };
  function ccLabel(n) { return EL2_CC[n] ? n + " · " + EL2_CC[n] : String(n); }
  function gSetCtl(id, v) {
    var el = $(id); if (!el) return;
    if (el.type === "checkbox") el.checked = !!v; else el.value = String(v);
    el.dispatchEvent(new Event("input", { bubbles: true })); el.dispatchEvent(new Event("change", { bubbles: true }));
  }
  var gen = { evo: { on: false, n: 2, amt: 2, scope: "all", anchor: true }, lfo: [], tn: null };
  function defLfo() { return { on: false, ch: 0, cc: 74, sh: "sin", per: 1, min: 0, max: 127, last: -1 }; }
  for (var gi = 0; gi < 3; gi++) gen.lfo.push(defLfo());
  var lfoK = 0;
  var LFO_SHAPES = [["sin", "Seno"], ["tri", "Triángulo"], ["saw", "Sierra"], ["isaw", "Sierra inversa"], ["sqr", "Cuadrada"], ["rnd", "Aleatoria escalonada"]];
  var LFO_PERS = [[0.25, "¼ de vuelta"], [0.5, "½ vuelta"], [1, "1 vuelta"], [2, "2 vueltas"], [4, "4 vueltas"], [8, "8 vueltas"], [16, "16 vueltas"]];
  function genStatus(msg) { var e = $("genStatus"); if (e) e.textContent = msg || ""; }
  function genData() {
    return {
      evo: { on: gen.evo.on, n: gen.evo.n, amt: gen.evo.amt, scope: gen.evo.scope, anchor: gen.evo.anchor },
      lfo: gen.lfo.map(function (l) { return { on: l.on, ch: l.ch, cc: l.cc, sh: l.sh, per: l.per, min: l.min, max: l.max }; }),
      tn: gen.tn ? { sc: gen.tn.sc, name: gen.tn.name, d: gen.tn.d.slice() } : null
    };
  }
  function regTn(tn) {
    var ok = tn && SCALES[tn.sc] && typeof tn.name === "string" && Array.isArray(tn.d) && tn.d.length >= 2 && tn.d.length <= 8 &&
      tn.d.every(function (x) { return x === (x | 0) && x >= 0 && x <= 6; });
    if (!ok) return false;
    var ent = null;
    PROGS.forEach(function (x) { if (x.id === "tn") ent = x; });
    if (!ent) { ent = { id: "tn" }; PROGS.push(ent); }
    ent.g = "Tonnetz"; ent.sc = tn.sc; ent.name = tn.name; ent.d = tn.d.slice();
    var sel = $("bProg"), op = null;
    Array.prototype.forEach.call(sel.options, function (o) { if (o.value === "tn") op = o; });
    if (!op) { var og = document.createElement("optgroup"); og.label = tr("Tonnetz"); op = document.createElement("option"); op.value = "tn"; og.appendChild(op); sel.appendChild(og); }
    op.textContent = tn.name;
    return true;
  }
  function clampN(v, lo, hi, d) { v = +v; return v >= lo && v <= hi ? v : d; }
  function setGen(g) {
    var e = (g && g.evo) || {};
    gen.evo = { on: !!e.on, n: clampN(e.n, 1, 16, 2) | 0, amt: clampN(e.amt, 1, 8, 2) | 0, scope: e.scope === "sel" ? "sel" : "all", anchor: e.anchor !== false };
    gen.lfo = [];
    for (var i = 0; i < 3; i++) {
      var s = (g && Array.isArray(g.lfo) && g.lfo[i]) || {}, l = defLfo();
      l.on = !!s.on; l.ch = clampN(s.ch, 0, 15, 0) | 0; l.cc = clampN(s.cc, 0, 127, 74) | 0;
      l.sh = LFO_SHAPES.some(function (x) { return x[0] === s.sh; }) ? s.sh : "sin";
      l.per = LFO_PERS.some(function (x) { return x[0] === +s.per; }) ? +s.per : 1;
      l.min = clampN(s.min, 0, 127, 0) | 0; l.max = clampN(s.max, 0, 127, 127) | 0;
      gen.lfo.push(l);
    }
    gen.tn = null;
    if (g && g.tn && regTn(g.tn)) gen.tn = { sc: g.tn.sc, name: g.tn.name, d: g.tn.d.slice() };
    if (!gen.evo.on) state.tracks.forEach(function (t) { t.mut = null; });
    genSyncUI();
  }
  function genSyncUI() {
    if (!$("gAmt")) return;
    $("gAmt").value = String(gen.evo.amt); $("gAmtO").textContent = String(gen.evo.amt);
    $("gAnchor").checked = gen.evo.anchor; $("gEvo").checked = gen.evo.on;
    $("gEvoN").value = String(gen.evo.n); $("gEvoNO").textContent = String(gen.evo.n); $("gEvoScope").value = gen.evo.scope;
    gen.lfo.forEach(function (l, i) {
      $("lfoOn" + i).checked = l.on; $("lfoCh" + i).value = String(l.ch);
      $("lfoCc" + i).value = String(l.cc); $("lfoCcO" + i).textContent = ccLabel(l.cc);
      $("lfoSh" + i).value = l.sh; $("lfoPer" + i).value = String(l.per);
      $("lfoMin" + i).value = String(l.min); $("lfoMinO" + i).textContent = String(l.min);
      $("lfoMax" + i).value = String(l.max); $("lfoMaxO" + i).textContent = String(l.max);
    });
  }
  function genSyncEditor(t) {
    if (!$("tch")) return;
    $("tch").value = t.ch == null ? "" : String(t.ch);
    var p = t.prob == null ? 100 : t.prob;
    $("gProb").value = String(p); $("gProbO").textContent = String(p);
  }

  /* Mutación: mueve golpes a pasos vecinos libres sin cambiar cuántos hay */
  function mutateArr(base, n, prot) {
    var L = base.length, a = base.slice(), ones = [], i;
    for (i = 0; i < L; i++) if (a[i] && i !== prot) ones.push(i);
    for (var m = 0; m < n && ones.length; m++) {
      var k = Math.floor(Math.random() * ones.length), from = ones[k], offs = [-2, -1, 1, 2];
      offs.sort(function () { return Math.random() - 0.5; });
      for (var j = 0; j < offs.length; j++) {
        var to = mod(from + offs[j], L);
        if (!a[to] && to !== prot) { a[from] = 0; a[to] = 1; ones[k] = to; break; }
      }
    }
    return a;
  }
  function protIdx(t) { return gen.evo.anchor ? mod(-t.rot, t.steps) : -1; }
  function genEvolve(c) {
    var e = gen.evo;
    if (!e.on || c < 1 || c % e.n !== 0) return;
    state.tracks.forEach(function (t, i) {
      if (e.scope === "sel" && i !== state.sel) return;
      t.mut = mutateArr(t.base, e.amt, protIdx(t)); t.mutBase = t.base;
    });
  }
  var POLY = [13, 11, 9, 14, 15, 10, 12, 16];
  function genPoly() {
    state.tracks.forEach(function (t, i) {
      var n = POLY[i % POLY.length], c = count(t), k = c > 0 ? Math.max(1, Math.min(n, Math.round(c * n / t.steps))) : 0;
      t.steps = n; t.base = euclid(n, k); t.rot = 0; t.mut = null; resyncTrack(i);
    });
    syncAll(); genStatus(tr("Longitudes distintas aplicadas."));
  }

  /* Bajo: caminata aleatoria sobre los grados */
  function genWalk() {
    var L = bass.steps, W = [[-2, 0.06], [-1, 0.24], [0, 0.4], [1, 0.24], [2, 0.06]], d = 0, first = true, i;
    if (!bass.base.some(function (v) { return v; })) { bass.base = euclid(L, Math.max(3, Math.round(L / 3))); bass.base[0] = 2; }
    var out = [];
    for (i = 0; i < L; i++) {
      if (bass.base[i]) {
        if (first) { d = 0; first = false; }
        else {
          var r = Math.random(), acc = 0, st = 0;
          for (var w = 0; w < W.length; w++) { acc += W[w][1]; if (r <= acc) { st = W[w][0]; break; } }
          d = Math.max(0, Math.min(7, d + st));
        }
      }
      out.push(d);
    }
    bass.deg = out; bass.pat = ""; $("bPat").value = "";
    renderBassGrid(); bassDirty = true; showBassInfo();
    genStatus(tr("Caminata generada sobre {0} pasos.", L));
  }

  /* Armonía: acordes de la escala que comparten dos notas (vecinos en el Tonnetz) */
  var NUMS = ["I", "II", "III", "IV", "V", "VI", "VII"];
  function genTonnetz() {
    var len = +$("gTnLen").value || 4, pg = progOf(bass.prog), S = SCALES[pg.sc];
    function tri(r) { return [S[r % 7], S[(r + 2) % 7], S[(r + 4) % 7]]; }
    function shared(a, b) { var n = 0; a.forEach(function (x) { if (b.indexOf(x) >= 0) n++; }); return n; }
    function adj(r) { var o = []; for (var x = 0; x < 7; x++) if (x !== r && shared(tri(r), tri(x)) === 2) o.push(x); return o; }
    function pick(l) { return l[Math.floor(Math.random() * l.length)]; }
    var d = [0], i, prev = -1;
    for (i = 1; i < len; i++) {
      var cur = d[i - 1], c = adj(cur);
      if (i === len - 1) { var cl = c.filter(function (x) { return shared(tri(x), tri(0)) === 2; }); if (cl.length) c = cl; }
      var nv = c.filter(function (x) { return x !== prev; });
      if (nv.length) c = nv;
      if (!c.length) c = [0, 1, 2, 3, 4, 5, 6].filter(function (x) { return x !== cur; });
      prev = cur; d.push(pick(c));
    }
    var toks = d.map(function (r) {
      var t3 = tri(r), i3 = ((t3[1] - t3[0]) % 12 + 12) % 12, i5 = ((t3[2] - t3[0]) % 12 + 12) % 12;
      return i5 === 6 ? NUMS[r].toLowerCase() + "°" : (i3 === 3 ? NUMS[r].toLowerCase() : NUMS[r] + (i5 === 8 ? "+" : ""));
    });
    gen.tn = { sc: pg.sc, name: toks.join(" – "), d: d };
    regTn(gen.tn);
    bass.prog = "tn"; $("bProg").value = "tn"; bassDirty = true; showBassInfo();
    genStatus(tr("Progresión Tonnetz: {0}", gen.tn.name));
  }

  /* LFO: controladores MIDI sincronizados con la vuelta */
  function lfoReset() { gen.lfo.forEach(function (l) { l.last = -1; }); }
  function lfoShape(sh, cyc, per) {
    var x = cyc / per, f = x - Math.floor(x);
    if (sh === "tri") return f < 0.5 ? f * 2 : 2 - f * 2;
    if (sh === "saw") return f;
    if (sh === "isaw") return 1 - f;
    if (sh === "sqr") return f < 0.5 ? 1 : 0;
    if (sh === "rnd") { var h = Math.sin((Math.floor(x) + 1) * 12.9898) * 43758.5453; return h - Math.floor(h); }
    return 0.5 - 0.5 * Math.cos(2 * Math.PI * f);
  }
  function lfoFeed(now) {
    var cpc = 24 * state.beats;
    while (timeAt(lfoK / cpc) < now + LOOK) {
      var tm = timeAt(lfoK / cpc), cyc = lfoK / cpc;
      gen.lfo.forEach(function (l) {
        if (!l.on) return;
        var v = Math.round(l.min + (l.max - l.min) * lfoShape(l.sh, cyc, l.per));
        v = Math.max(0, Math.min(127, v));
        if (v !== l.last) { l.last = v; sendAt([0xB0 | l.ch, l.cc & 127, v], tm); }
      });
      lfoK++;
    }
  }

  /* Interfaz */
  (function genBuildUI() {
    var tch = $("tch"), o = document.createElement("option"); o.value = ""; o.textContent = "Heredar (canal general)"; tch.appendChild(o);
    for (var c = 0; c < 16; c++) { var oc = document.createElement("option"); oc.value = String(c); oc.textContent = String(c + 1); tch.appendChild(oc); }
    tch.addEventListener("change", function () { allNotesOff(); var t = state.tracks[state.sel]; t.ch = tch.value === "" ? null : +tch.value; });
    var box = $("lfoBox");
    function mk(tag, props) { var e = document.createElement(tag); Object.keys(props || {}).forEach(function (k) { e[k] = props[k]; }); return e; }
    function sel(id, label, opts) {
      var lab = mk("label", { className: "sel-field", htmlFor: id }), sp = mk("span"), s = mk("select", { id: id });
      sp.textContent = label; opts.forEach(function (p) { var op = mk("option", { value: String(p[0]) }); op.textContent = p[1]; s.appendChild(op); });
      lab.appendChild(sp); lab.appendChild(s); return lab;
    }
    function rng(id, oid, label) {
      var lab = mk("label", { className: "field", htmlFor: id }), sp = mk("span"), r = mk("input", { id: id, type: "range", min: "0", max: "127", value: "0" }), out = mk("output", { id: oid });
      sp.textContent = label; lab.appendChild(sp); lab.appendChild(r); lab.appendChild(out); return lab;
    }
    var chs = []; for (var k = 0; k < 16; k++) chs.push([k, String(k + 1)]);
    for (var i = 0; i < 3; i++) (function (i) {
      var row = mk("div", { className: "lfo" }), ck = mk("label", { className: "check", htmlFor: "lfoOn" + i }), cb = mk("input", { id: "lfoOn" + i, type: "checkbox" });
      ck.appendChild(cb); ck.appendChild(document.createTextNode(" LFO " + (i + 1)));
      row.appendChild(ck);
      row.appendChild(sel("lfoCh" + i, "Canal", chs));
      row.appendChild(rng("lfoCc" + i, "lfoCcO" + i, "Controlador (CC)"));
      row.appendChild(sel("lfoSh" + i, "Forma", LFO_SHAPES));
      row.appendChild(sel("lfoPer" + i, "Periodo", LFO_PERS));
      row.appendChild(rng("lfoMin" + i, "lfoMinO" + i, "Mínimo"));
      row.appendChild(rng("lfoMax" + i, "lfoMaxO" + i, "Máximo"));
      box.appendChild(row);
      function read() {
        var l = gen.lfo[i];
        l.on = $("lfoOn" + i).checked; l.ch = +$("lfoCh" + i).value; l.cc = +$("lfoCc" + i).value; l.sh = $("lfoSh" + i).value; l.per = +$("lfoPer" + i).value;
        l.min = +$("lfoMin" + i).value; l.max = +$("lfoMax" + i).value; l.last = -1;
        $("lfoCcO" + i).textContent = ccLabel(l.cc); $("lfoMinO" + i).textContent = String(l.min); $("lfoMaxO" + i).textContent = String(l.max);
      }
      row.addEventListener("input", read); row.addEventListener("change", read);
    })(i);

    $("gProb").addEventListener("input", function () { var t = state.tracks[state.sel]; t.prob = +$("gProb").value; $("gProbO").textContent = String(t.prob); });
    $("gAmt").addEventListener("input", function () { gen.evo.amt = +$("gAmt").value; $("gAmtO").textContent = String(gen.evo.amt); });
    $("gAnchor").addEventListener("change", function () { gen.evo.anchor = $("gAnchor").checked; });
    $("gEvo").addEventListener("change", function () { gen.evo.on = $("gEvo").checked; if (!gen.evo.on) state.tracks.forEach(function (t) { t.mut = null; }); });
    $("gEvoN").addEventListener("input", function () { gen.evo.n = +$("gEvoN").value; $("gEvoNO").textContent = String(gen.evo.n); });
    $("gEvoScope").addEventListener("change", function () { gen.evo.scope = $("gEvoScope").value; });
    $("gMut").addEventListener("click", function () {
      var t = state.tracks[state.sel]; t.base = mutateArr(t.base, gen.evo.amt, protIdx(t)); t.mut = null;
      syncEditor(); renderTracks(); genStatus(tr("Pista mutada: {0} pulsos conservados.", count(t)));
    });
    $("gMutAll").addEventListener("click", function () {
      state.tracks.forEach(function (t) { t.base = mutateArr(t.base, gen.evo.amt, protIdx(t)); t.mut = null; });
      syncEditor(); renderTracks(); genStatus(tr("Todas las pistas mutadas."));
    });
    $("gAdopt").addEventListener("click", function () {
      var n = 0;
      state.tracks.forEach(function (t) { if (t.mut && t.mutBase === t.base) { t.base = t.mut.slice(); t.mut = null; n++; } });
      syncEditor(); renderTracks();
      genStatus(n ? tr("Variación adoptada en {0} pista(s).", n) : tr("No hay variación que adoptar: activa Evolucionar y deja sonar unas vueltas."));
    });
    $("gPoly").addEventListener("click", genPoly);
    $("gWalk").addEventListener("click", genWalk);
    $("gTonnetz").addEventListener("click", genTonnetz);

    /* Tabla de perfiles de equipo. Cada fila: puerto (regex), canal general, canal por pista (fn o null=hereda),
       nota por pista (fn o null=no tocar), canales de bajo y arpegio, y los textos.
       VERIFICADO: ESX-1 (notas de batería, reloj Ext) y Sampler (parte n = canal n) según los manuales de Korg.
       PROPUESTO: canales de FM-1; canal 1 de la R3 (la parte del manual consultada no da el canal por defecto). */
    var ESX_NOTES = [36, 38, 40, 41, 43, 45, 48, 50];
    var PROFILES = {
      fm: { re: /fm.?-?1|m-?vave/i, gen: null, tch: function (i) { return i; }, note: null, bCh: 8, aCh: 9,
        ok: "Perfil FM-1 aplicado y salida «{0}» elegida.", no: "Perfil FM-1 aplicado. No encontré una salida llamada FM-1: conecta el MIDI y elígela en Salida." },
      esx: { re: /electribe|esx|korg/i, gen: 0, tch: function () { return null; }, note: function (i) { return ESX_NOTES[i % ESX_NOTES.length]; }, bCh: null, aCh: null,
        ok: "Perfil Electribe ESX-1 aplicado y salida «{0}» elegida.", no: "Perfil Electribe ESX-1 aplicado. No encontré una salida con ese nombre: conecta el MIDI y elígela en Salida." },
      es: { re: /electribe|esx|korg/i, gen: null, tch: function (i) { return i; }, note: function () { return 60; }, bCh: null, aCh: null,
        ok: "Perfil Electribe Sampler aplicado y salida «{0}» elegida.", no: "Perfil Electribe Sampler aplicado. No encontré una salida con ese nombre: conecta el MIDI y elígela en Salida." },
      ab: { re: /loopmidi|ableton|iac|virtual/i, gen: 9, tch: function () { return null; }, note: null, bCh: 0, aCh: 1,
        ok: "Perfil Ableton Live aplicado y salida «{0}» elegida.", no: "Perfil Ableton Live aplicado. No encontré un puerto MIDI virtual: crea uno (loopMIDI en Windows, IAC en Mac) y elígelo en Salida." },
      r3: { re: /r3|korg/i, gen: 0, tch: function () { return null; }, note: null, bCh: 0, aCh: 0,
        ok: "Perfil Korg R3 aplicado y salida «{0}» elegida.", no: "Perfil Korg R3 aplicado. No encontré una salida con ese nombre: conecta el MIDI y elígela en Salida." }
    };
    function applyProfile(id) {
      var P = PROFILES[id], found = null;
      if (midi.access) midi.access.outputs.forEach(function (p) { if (!found && P.re.test(p.name || "")) found = p; });
      allNotesOff();
      if (P.gen != null) { var chEl = $("midiCh"); if (chEl) { chEl.value = String(P.gen); chEl.dispatchEvent(new Event("input", { bubbles: true })); chEl.dispatchEvent(new Event("change", { bubbles: true })); } }
      state.tracks.forEach(function (t, i) { t.ch = P.tch(i); if (P.note) t.note = P.note(i); });
      if (P.bCh != null) gSetCtl("bCh", P.bCh);
      if (P.aCh != null) gSetCtl("aCh", P.aCh);
      midi.clockOut = true; ui.midiClock.checked = true;
      if (found) { midi.out = found; ui.midiOut.value = found.id; }
      resyncClock(); syncEditor(); renderTracks();
      setStatus(found ? tr(P.ok, found.name) : tr(P.no), found ? "ok" : "");
    }
    [["fmProfile", "fm"], ["esxProfile", "esx"], ["esProfile", "es"], ["r3Profile", "r3"], ["abProfile", "ab"]].forEach(function (x) {
      var el = $(x[0]); if (el) el.addEventListener("click", function () { applyProfile(x[1]); });
    });
  })();
  if (typeof RESETS !== "undefined") {
  RESETS.gen = function () {
    state.tracks.forEach(function (t) { t.prob = 100; t.mut = null; });
    var g = genData(); g.evo = null; g.lfo = gen.lfo.map(function (l) { return { on: l.on, ch: l.ch, cc: l.cc, sh: l.sh, per: l.per, min: l.min, max: l.max }; });
    setGen(g); syncEditor(); genStatus("");
  };
  RESETS.mod = function () { var g = genData(); g.lfo = null; setGen(g); };
  }

  /* ---------- Pizarra en blanco (arranque vacío y botón «Vaciar todo») ---------- */
  var DEF_BASS = null, DEF_ARP = null, DEF_MIDI = null;
  function blankPreset() {
    var bd = JSON.parse(JSON.stringify(DEF_BASS || bassData())), ad = JSON.parse(JSON.stringify(DEF_ARP || arpData())), i, pats = [];
    bd.on = false; bd.steps = 16; bd.base = []; bd.deg = []; for (i = 0; i < 16; i++) { bd.base.push(0); bd.deg.push(0); } bd.pat = "";
    ad.on = false; ad.pre = "";
    for (i = 0; i < 8; i++) pats.push(state.tracks.map(function () { return { steps: 16, base: euclid(16, 0), rot: 0 }; }));
    return { v: 1, app: "Clave Circular " + FW, name: "__hist", names: null, bass: bd, arp: ad, bpm: 100, beats: 4, mode: "loop", cur: 0, song: [], patterns: pats,
      tracks: TRACKS.map(function (t) { return { id: t.id, kit: "base", vol: 1, panv: 0, pitch: 0, dec: 1, rev: false, note: t.note, mute: false, sample: null }; }) };
  }
  function blankSlate() {
    applyPreset(blankPreset()); ui.kitAll.value = "base";
    DEF_BASS = JSON.parse(JSON.stringify(bassData())); DEF_ARP = JSON.parse(JSON.stringify(arpData()));
    DEF_MIDI = { ch: ui.midiCh.value, vel: ui.midiVel.value, clock: ui.midiClock.checked, local: ui.midiLocal.checked };
  }

  /* ---------- Biblioteca de patterns ---------- */
  var LKEY = PKEY + ".lib", memLib = [];
  function readLib() { try { var r = localStorage.getItem(LKEY); var a = r ? JSON.parse(r) : memLib; return Array.isArray(a) ? a : []; } catch (e) { return memLib; } }
  function writeLib(a) { memLib = a; try { localStorage.setItem(LKEY, JSON.stringify(a)); return true; } catch (e) { return false; } }
  function libStatus(msg, kind) { var el = $("libStatus"); if (el) { el.textContent = msg; el.className = "status" + (kind ? " " + kind : ""); } }
  function libValid(e) {
    return !!e && e.kind === "pattern" && typeof e.name === "string" && Array.isArray(e.tracks) && e.tracks.length > 0 && e.tracks.every(function (d) {
      return d && typeof d.id === "string" && d.steps >= 2 && d.steps <= 32 && Array.isArray(d.base) && d.base.length === d.steps;
    });
  }
  function libCapture(name) {
    var s = snap();
    return { v: 1, kind: "pattern", name: name, bpm: state.bpm, beats: state.beats,
      tracks: state.tracks.map(function (t, i) { return { id: t.id, steps: s[i].steps, base: s[i].base.slice(), rot: s[i].rot || 0 }; }) };
  }
  function libFill() {
    var sel = $("libList"); if (!sel) return;
    var a = readLib(), keep = sel.value;
    sel.innerHTML = "";
    if (!a.length) { var o = document.createElement("option"); o.value = ""; o.textContent = tr("(vacía)"); sel.appendChild(o); return; }
    a.forEach(function (e, i) { var o = document.createElement("option"); o.value = String(i); o.textContent = e.name; sel.appendChild(o); });
    if (keep && +keep < a.length) sel.value = keep;
  }
  function libApply(e, slot, withTempo) {
    var live = slot === state.cur;
    state.patterns[state.cur] = snap();
    state.tracks.forEach(function (t, k) {
      var d = null;
      e.tracks.forEach(function (x) { if (x.id === t.id) d = x; });
      var n = d ? { steps: d.steps | 0, base: d.base.slice(), rot: +d.rot || 0 } : { steps: t.steps, base: t.base.map(function () { return 0; }), rot: 0 };
      state.patterns[slot][k] = n;
      if (live) { t.steps = n.steps; t.base = n.base.slice(); t.rot = n.rot; t.mut = null; resyncTrack(k); }
    });
    if (withTempo) { state.bpm = Math.max(50, Math.min(200, +e.bpm || state.bpm)); state.beats = Math.max(2, Math.min(8, +e.beats || state.beats)); }
    if (live) { reanchor(); resyncClock(); }
    syncAll();
  }
  (function () {
    var slot = $("libSlot"); if (!slot) return;
    var o = document.createElement("option"); o.value = "cur"; o.textContent = tr("Patrón actual"); slot.appendChild(o);
    "ABCDEFGH".split("").forEach(function (L, i) { var p = document.createElement("option"); p.value = String(i); p.textContent = L; slot.appendChild(p); });
    libFill();
    $("libSave").addEventListener("click", function () {
      var name = ($("libName").value || "").trim() || tr("Pattern {0}", readLib().length + 1);
      var a = readLib(), e = libCapture(name), done = false;
      a = a.map(function (x) { if (!done && x.name === name) { done = true; return e; } return x; });
      if (!done) a.push(e);
      var ok = writeLib(a); libFill(); $("libList").value = String(a.indexOf(e) >= 0 ? a.indexOf(e) : a.length - 1);
      libStatus(ok ? tr("Pattern «{0}» guardado en la biblioteca.", name) : tr("Guardado solo hasta cerrar la página: el navegador no permite guardar aquí."), ok ? "ok" : "err");
    });
    $("libLoad").addEventListener("click", function () {
      var a = readLib(), e = a[+$("libList").value];
      if (!libValid(e)) { libStatus(tr("No hay un pattern elegido."), "err"); return; }
      var s = $("libSlot").value, to = s === "cur" ? state.cur : +s;
      libApply(e, to, $("libTempo").checked);
      libStatus(tr("Pattern «{0}» cargado en {1}.", e.name, "ABCDEFGH".charAt(to)), "ok");
    });
    $("libDel").addEventListener("click", function () {
      var a = readLib(), i = +$("libList").value;
      if (!a[i]) { libStatus(tr("No hay un pattern elegido."), "err"); return; }
      var nm = a[i].name; a.splice(i, 1); writeLib(a); libFill();
      libStatus(tr("Pattern «{0}» borrado.", nm), "ok");
    });
    $("libExport").addEventListener("click", function () {
      var a = readLib();
      if (!a.length) { libStatus(tr("La biblioteca está vacía."), "err"); return; }
      saveTextFile("ClaveCircular_biblioteca.json", JSON.stringify({ v: 1, kind: "patternlib", items: a }, null, 1)).then(function (ok) {
        libStatus(ok ? tr("Biblioteca exportada ({0} patterns).", a.length) : tr("No se pudo guardar el archivo."), ok ? "ok" : "err");
      });
    });
    $("libImportBtn").addEventListener("click", function () { $("libImport").click(); });
    $("libImport").addEventListener("change", function () {
      var f = this.files && this.files[0], inp = this; if (!f) return;
      var rd = new FileReader();
      rd.onload = function () {
        var d; try { d = JSON.parse(String(rd.result)); } catch (er) { d = null; }
        var items = d && d.kind === "patternlib" && Array.isArray(d.items) ? d.items : (d && d.kind === "pattern" ? [d] : []);
        items = items.filter(libValid);
        if (!items.length) { libStatus(tr("El archivo no contiene patterns válidos."), "err"); }
        else {
          var a = readLib();
          items.forEach(function (e) { var done = false; a = a.map(function (x) { if (!done && x.name === e.name) { done = true; return e; } return x; }); if (!done) a.push(e); });
          writeLib(a); libFill();
          libStatus(tr("Importados {0} patterns.", items.length), "ok");
        }
        inp.value = "";
      };
      rd.readAsText(f);
    });
  })();

  /* ---------- Barra fija (tocar y tempo siempre a la vista) y ajustes plegados ---------- */
  (function () {
    var strip = $("strip"), play = $("play"), bpm = $("bpm"), tools = document.querySelector(".tools");
    if (strip && strip.parentNode && play && bpm) {
      var dock = document.createElement("div"); dock.className = "dock"; dock.id = "dock";
      var dp = document.createElement("button"); dp.type = "button"; dp.id = "dockPlay";
      var box = document.createElement("div"); box.className = "dockBpm";
      var bm = document.createElement("button"); bm.type = "button"; bm.id = "dockMinus"; bm.textContent = "−"; bm.setAttribute("aria-label", "BPM −1");
      var bp = document.createElement("button"); bp.type = "button"; bp.id = "dockPlus"; bp.textContent = "+"; bp.setAttribute("aria-label", "BPM +1");
      strip.parentNode.insertBefore(dock, strip);
      dock.appendChild(dp); dock.appendChild(strip); box.appendChild(bm); box.appendChild(bp); dock.appendChild(box);
      var syncPlay = function () {
        var on = play.getAttribute("aria-pressed") === "true";
        dp.textContent = on ? "■" : "▶"; dp.setAttribute("aria-pressed", on ? "true" : "false"); dp.setAttribute("aria-label", (play.textContent || "").trim());
      };
      syncPlay();
      new MutationObserver(syncPlay).observe(play, { attributes: true, childList: true, characterData: true, subtree: true });
      dp.addEventListener("click", function () { play.click(); });
      var nudge = function (d) { bpm.value = String(Math.max(+bpm.min, Math.min(+bpm.max, (+bpm.value) + d))); bpm.dispatchEvent(new Event("input", { bubbles: true })); };
      bm.addEventListener("click", function () { nudge(-1); });
      bp.addEventListener("click", function () { nudge(1); });
    }
    if (tools && tools.parentNode) {
      var det = document.createElement("details"); det.className = "adv";
      var sm = document.createElement("summary"); sm.textContent = "Ajustes de pantalla";
      tools.parentNode.insertBefore(det, tools); det.appendChild(sm); det.appendChild(tools);
    }
  })();

  /* ---------- Botón «Vaciar todo» ---------- */
  (function () {
    var play = $("play"); if (!play || !play.parentNode) return;
    var b = document.createElement("button"); b.type = "button"; b.id = "blankAll"; b.textContent = "Vaciar todo";
    play.parentNode.appendChild(b);
    b.addEventListener("click", function () {
      if (!window.confirm(tr("¿Vaciar todo y empezar en blanco? Se pierde lo que no hayas guardado."))) return;
      if (play.getAttribute("aria-pressed") === "true") play.click();
      allNotesOff(); blankSlate(); ui.scene.value = ""; syncAll();
    });
  })();

  /* ---------- Inicio ---------- */
  i18nStatic(); $("langSel").value = LANG; showMon();
  blankSlate();
  setupPanels();
  (function () { var bo = document.createElement("option"); bo.value = ""; bo.textContent = tr("— Pizarra en blanco —"); ui.scene.insertBefore(bo, ui.scene.firstChild); ui.scene.value = ""; })();
  renderPacks(); renderKitAll(); renderPList();
  loadLayout();
  setView(lsGet("cc.view") === "bass" ? "bass" : "perc");
  idbOpen().then(idbLoad).then(function (items) {
    if (items.length) {
      addToLib(items.map(function (i) { return { pack: i.pack, name: i.name, blob: i.blob }; }), false);
      setPackStatus(tr("{0} muestra(s) recuperadas de este navegador.", items.length), "ok");
    }
  }).catch(function () { /* sin IndexedDB */ }).then(restoreSession);
  setPlayUI();
  updateSongStatus();
  resize();
  requestAnimationFrame(draw);
})();
</script>
