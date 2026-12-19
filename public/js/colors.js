const modeSelect = select('#modeSelect');
const presetList = select('#presetList');
const radiusSlider = select('#radiusSlider');
const radiusBadge = select('#radiusBadge');
const containerPicker = select('#containerColor');
const accentPicker = select('#accentColor');
const exportBtn = select('#exportBtn');
const exportBlock = select('#exportBlock');
const resetBtn = select('#resetBtn');

const presets = [
  { name: 'default', container: '#131313', accent: '#d3ac5f', accentD: '#b8954f', accentL: '#dfbf79', radius: '.8em' },
  { name: 'laravel', container: '#18181b', accent: '#FF2D20', accentD: '#DE2317', accentL: '#FF5A4E', radius: '.5em' },
  { name: 'claude.ai', container: '#1f1e1d', accent: '#D97757', accentD: '#BF5F41', accentL: '#E39679', radius: '1em' },
  { name: 'stripe', container: '#0a0f2c', accent: '#635bff', accentD: '#4b44d6', accentL: '#7a73ff', radius: '.5em' },
  { name: 'spotify', container: '#121212', accent: '#1DB954', accentD: '#169C46', accentL: '#3EE076', radius: '2em' },
  { name: 'vercel', container: '#000000', accent: '#ffffff', accentD: '#d4d4d4', accentL: '#ffffff', radius: '.4em' },
  { name: 'linear', container: '#14151f', accent: '#5E6AD2', accentD: '#4A55B4', accentL: '#8188E0', radius: '.6em' },
  { name: 'notion', container: '#191919', accent: '#2F3437', accentD: '#000000', accentL: '#5A5F62', radius: '.4em' },
  { name: 'figma', container: '#1e1e1e', accent: '#A259FF', accentD: '#8C3FE0', accentL: '#BC85FF', radius: '.9em' },
  { name: 'shopify', container: '#1a1c1e', accent: '#95BF47', accentD: '#7FA836', accentL: '#AED26A', radius: '.7em' },
  { name: 'discord', container: '#1e1f22', accent: '#5865F2', accentD: '#4752C4', accentL: '#7983F5', radius: '1.1em' },
  { name: 'airbnb', container: '#141414', accent: '#FF385C', accentD: '#E31C5F', accentL: '#FF6B84', radius: '1.2em' }
];

const grayOrder = [
  'raw-gray-950', 'raw-gray-900', 'raw-gray-850', 'raw-gray-800',
  'raw-gray-700', 'raw-gray-600', 'raw-gray-500', 'raw-gray-400',
  'raw-gray-350', 'raw-gray-300', 'raw-gray-250', 'raw-gray-200',
  'raw-gray-150', 'raw-gray-100', 'raw-gray-50', 'raw-gray-25',
  'raw-gray-15'
];

const defaultRawGrays = {
  'raw-gray-950': '#0b0b0b',
  'raw-gray-900': '#131313',
  'raw-gray-850': '#1a1a1a',
  'raw-gray-800': '#333333',
  'raw-gray-700': '#4d4d4d',
  'raw-gray-600': '#696969',
  'raw-gray-500': '#7a7a7a',
  'raw-gray-400': '#8a8a8a',
  'raw-gray-350': '#b1b1b1',
  'raw-gray-300': '#cccccc',
  'raw-gray-250': '#d4d4d4',
  'raw-gray-200': '#e4e4e4',
  'raw-gray-150': '#e8e8e8',
  'raw-gray-100': '#f4f4f4',
  'raw-gray-50': '#f7f7f7',
  'raw-gray-25': '#fafafa',
  'raw-gray-15': '#ffffff',
  'raw-subtle-d': '#ffffff12',
  'raw-subtle-l': '#00000014'
};

const darkDefaults = {
  container: '#131313',
  accent: '#d3ac5f',
  accentD: '#b8954f',
  accentL: '#dfbf79',
  radius: 0.8,
  semantic: {
    red: '#d46a6a',
    orange: '#d49a6a',
    yellow: '#d4bf6a',
    green: '#7fbf8c',
    blue: '#7f9ed4',
    purple: '#c974c0',
    pink: '#d47fa8'
  }
};

const lightDefaults = {
  container: '#131313',
  accent: '#cca968',
  accentD: '#b59252',
  accentL: '#dab97b',
  radius: 0.8,
  semantic: {
    red: '#dc2626',
    orange: '#c2571a',
    yellow: '#a16207',
    green: '#15803d',
    blue: '#2563eb',
    purple: '#9333ea',
    pink: '#db2777'
  }
};

const initialMode = hasClass('d-light', document.body) ? 'light' : 'dark';
const initialDefaults = getModeDefaults(initialMode);

const state = {
  mode: initialMode,
  container: initialDefaults.container,
  accent: initialDefaults.accent,
  accentD: initialDefaults.accentD,
  accentL: initialDefaults.accentL,
  radius: initialDefaults.radius,
  activePreset: 'default',
  customAccent: false,
  customSemantic: new Set(),
  semantic: { ...initialDefaults.semantic },
  rawGrays: { ...defaultRawGrays },
  derived: {}
};

let isSyncingPickers = false;
modeSelect.value = state.mode;

function clamp(v, a, b) {
  return Math.max(a, Math.min(b, v));
}

function hexToRgb(hex) {
  let clean = String(hex).replace('#', '').trim();
  if (clean.length === 3) clean = clean.split('').map((c) => c + c).join('');
  const n = parseInt(clean, 16);
  return { r: (n >> 16) & 255, g: (n >> 8) & 255, b: n & 255 };
}

function rgbToHex({ r, g, b }) {
  const toHex = (x) => clamp(Math.round(x), 0, 255).toString(16).padStart(2, '0');
  return `#${toHex(r)}${toHex(g)}${toHex(b)}`;
}

function rgbToHsl({ r, g, b }) {
  const rn = r / 255;
  const gn = g / 255;
  const bn = b / 255;
  const max = Math.max(rn, gn, bn);
  const min = Math.min(rn, gn, bn);
  const l = (max + min) / 2;

  if (max === min) {
    return { h: 0, s: 0, l: Math.round(l * 10000) / 100 };
  }

  const d = max - min;
  const s = l > 0.5 ? d / (2 - max - min) : d / (max + min);
  let h = 0;
  if (max === rn) h = (gn - bn) / d + (gn < bn ? 6 : 0);
  else if (max === gn) h = (bn - rn) / d + 2;
  else h = (rn - gn) / d + 4;

  return {
    h: Math.round((h / 6) * 360 * 100) / 100,
    s: Math.round(s * 10000) / 100,
    l: Math.round(l * 10000) / 100
  };
}

function hslToRgb({ h, s, l }) {
  const hn = (((h % 360) + 360) % 360) / 360;
  const sn = s / 100;
  const ln = l / 100;
  if (sn === 0) {
    const v = Math.round(ln * 255);
    return { r: v, g: v, b: v };
  }

  const q = ln < 0.5 ? ln * (1 + sn) : ln + sn - ln * sn;
  const p = 2 * ln - q;
  const channels = [hn + 1 / 3, hn, hn - 1 / 3].map((x) => {
    const t = (x + 1) % 1;
    if (t < 1 / 6) return p + (q - p) * 6 * t;
    if (t < 1 / 2) return q;
    if (t < 2 / 3) return p + (q - p) * (2 / 3 - t) * 6;
    return p;
  });

  return {
    r: Math.round(channels[0] * 255),
    g: Math.round(channels[1] * 255),
    b: Math.round(channels[2] * 255)
  };
}

function modifyHex(hex, { dh = 0, ds = 0, dl = 0 }) {
  const hsl = rgbToHsl(hexToRgb(hex));
  hsl.h = (hsl.h + dh) % 360;
  hsl.s = clamp(hsl.s + ds, 0, 100);
  hsl.l = clamp(hsl.l + dl, 0, 100);
  return rgbToHex(hslToRgb(hsl));
}

function computeLightnessStops(hsl) {
  if (hsl.l > 50) {
    const lightL = clamp(hsl.l, 74, 100);
    return {
      'raw-gray-950': 4.3,
      'raw-gray-900': 7.5,
      'raw-gray-850': 10.2,
      'raw-gray-800': 20.0,
      'raw-gray-700': 30.2,
      'raw-gray-600': 41.2,
      'raw-gray-500': 47.8,
      'raw-gray-400': 54.1,
      'raw-gray-350': clamp(lightL - 18, 56, 72),
      'raw-gray-300': clamp(lightL - 14, 59, 80),
      'raw-gray-250': clamp(lightL - 11, 62, 84),
      'raw-gray-200': clamp(lightL - 8, 65, 90),
      'raw-gray-150': clamp(lightL - 6, 67, 92),
      'raw-gray-100': clamp(lightL - 3.8, 69, 95.7),
      'raw-gray-50': clamp(lightL - 1.5, 71.5, 97.5),
      'raw-gray-25': lightL,
      'raw-gray-15': clamp(lightL + (lightL >= 97 ? 1.5 : 3.2), lightL, 100)
    };
  }

  const darkL = clamp(hsl.l, 0, 26);
  const lightShift = clamp((7.5 - hsl.l) * 0.14, -5.5, 1.2);
  const topL = hsl.s > 2
    ? clamp(99.3 + lightShift * 0.25, 95, 99.6)
    : clamp(100 + lightShift * 0.35, 96, 100);

  return {
    'raw-gray-950': clamp(darkL - 3.2, 0, darkL),
    'raw-gray-900': darkL,
    'raw-gray-850': clamp(darkL + 2.8, darkL + 2.2, 30),
    'raw-gray-800': Math.max(20.0, darkL + 10),
    'raw-gray-700': Math.max(30.2, darkL + 18),
    'raw-gray-600': 41.2,
    'raw-gray-500': 47.8,
    'raw-gray-400': 54.1,
    'raw-gray-350': 69.4,
    'raw-gray-300': 80.0,
    'raw-gray-250': clamp(83.1 + lightShift * 0.6, 76, 85),
    'raw-gray-200': clamp(89.4 + lightShift * 0.7, 82, 91),
    'raw-gray-150': clamp(91.0 + lightShift * 0.6, 85, 92.5),
    'raw-gray-100': clamp(95.7 + lightShift, 87, 96.5),
    'raw-gray-50': clamp(96.9 + lightShift * 0.8, 89, 97.6),
    'raw-gray-25': clamp(98.0 + lightShift * 0.65, 91, 98.8),
    'raw-gray-15': topL
  };
}

function computeStepSaturation(hsl, key, l) {
  if (hsl.s === 0) return 0;
  if (hsl.l > 50) {
    if (key === 'raw-gray-25') return hsl.s;
    if (l >= 75) return clamp(hsl.s * 0.85, 0, 70);
    return Math.min(hsl.s, 32);
  }
  if (l <= 50) return Math.min(hsl.s, 75);
  const ratio = (l - 50) / 50;
  return Math.min(hsl.s, 55) * (0.45 + 0.55 * (1 - ratio));
}

function deriveRawGrays(baseHex) {
  if (baseHex.toLowerCase() === '#131313') {
    return { ...defaultRawGrays };
  }
  const hsl = rgbToHsl(hexToRgb(baseHex));
  const stops = computeLightnessStops(hsl);
  const result = {};

  let prevL = 0;
  grayOrder.forEach((key) => {
    const l = clamp(Math.max(stops[key], prevL), 0, 100);
    prevL = l;
    const s = computeStepSaturation(hsl, key, l);
    result[key] = rgbToHex(hslToRgb({ h: hsl.h, s, l }));
  });

  result['raw-subtle-d'] = '#ffffff12';
  result['raw-subtle-l'] = '#00000014';
  return result;
}

function getModeDefaults(mode) {
  return mode === 'light' ? lightDefaults : darkDefaults;
}

function deriveSemanticSet(semanticMap) {
  const out = {};
  Object.keys(semanticMap).forEach((key) => {
    const main = semanticMap[key];
    out[key] = main;
    out[`${key}-hover`] = modifyHex(main, { dl: -6 });
    out[`${key}-active`] = modifyHex(main, { dl: -14 });
    out[`${key}-inactive`] = modifyHex(main, { dl: 16, ds: -10 });
  });
  return out;
}

function readEventValue(e, el) {
  if (typeof e === 'string') return e;
  return e.detail ?? e.target?.value ?? el.value;
}

function bindPicker(picker, onValue) {
  if (!picker) return;
  const handler = (e) => {
    if (isSyncingPickers) return;
    const val = readEventValue(e, picker);
    if (val) onValue(val);
  };
  listen(picker, 'change', handler);
  listen(picker, 'input', handler);
  if (typeof picker.on === 'function') {
    picker.on('change', handler);
  }
}

function setPickerHex(picker, hex) {
  if (!picker) return;
  isSyncingPickers = true;
  if (typeof picker.setHex === 'function') picker.setHex(hex);
  else picker.value = hex;
  isSyncingPickers = false;
}

function deriveTheme() {
  state.rawGrays = deriveRawGrays(state.container);
  state.derived = {
    accent: state.accent,
    'accent-d': state.accentD || modifyHex(state.accent, { dl: -10, ds: -5 }),
    'accent-l': state.accentL || modifyHex(state.accent, { dl: 10, ds: 5 }),
    'base-radius': `${state.radius}em`,
    ...deriveSemanticSet(state.semantic)
  };
}

function applyDerived() {
  const rootStyle = document.documentElement.style;
  Object.entries(state.rawGrays).forEach(([k, v]) => rootStyle.setProperty(`--${k}`, v));
  Object.entries(state.derived).forEach(([k, v]) => rootStyle.setProperty(`--${k}`, v));
  if (radiusBadge) radiusBadge.textContent = `${Number(state.radius).toFixed(2)}em`;
}

function formatSemanticLines(palette, derived) {
  const lines = [];
  Object.keys(palette).forEach((key) => {
    lines.push('');
    lines.push(`  --${key}: ${derived[key]};`);
    lines.push(`  --${key}-hover: ${derived[`${key}-hover`]};`);
    lines.push(`  --${key}-active: ${derived[`${key}-active`]};`);
    lines.push(`  --${key}-inactive: ${derived[`${key}-inactive`]};`);
  });
  return lines;
}

function buildExportCss() {
  const darkPalette = { ...darkDefaults.semantic };
  const lightPalette = { ...lightDefaults.semantic };
  state.customSemantic.forEach((key) => {
    darkPalette[key] = state.semantic[key];
    lightPalette[key] = state.semantic[key];
  });

  const darkSemantic = deriveSemanticSet(darkPalette);
  const lightSemantic = deriveSemanticSet(lightPalette);
  const accentSet = (defaults) => ({
    d: state.customAccent ? state.derived['accent-d'] : defaults.accentD,
    main: state.customAccent ? state.derived.accent : defaults.accent,
    l: state.customAccent ? state.derived['accent-l'] : defaults.accentL
  });

  const darkAccent = accentSet(darkDefaults);
  const lightAccent = accentSet(lightDefaults);

  return [
    ':root {',
    '  --raw-white: #ffffff;',
    '  --raw-black: #000000;',
    '',
    ...grayOrder.map((key) => `  --${key}: ${state.rawGrays[key]};`),
    '',
    `  --raw-subtle-d: ${state.rawGrays['raw-subtle-d']};`,
    `  --raw-subtle-l: ${state.rawGrays['raw-subtle-l']};`,
    '',
    '  --white: var(--raw-white);',
    '  --black: var(--raw-black);',
    '',
    `  --accent-d: ${darkAccent.d};`,
    `  --accent: ${darkAccent.main};`,
    `  --accent-l: ${darkAccent.l};`,
    ...formatSemanticLines(darkPalette, darkSemantic),
    '',
    `  --base-radius: ${state.derived['base-radius']};`,
    '',
    '  --content-d: var(--raw-gray-500);',
    '  --content: var(--raw-gray-350);',
    '  --content-l: var(--raw-gray-150);',
    '',
    '  --container-d: var(--raw-gray-950);',
    '  --container: var(--raw-gray-900);',
    '  --container-l: var(--raw-gray-850);',
    '',
    '  --separator: var(--raw-gray-850);',
    '  --highlight: var(--raw-gray-600);',
    '  --border-normal: var(--raw-gray-700);',
    '  --border-muted: var(--raw-gray-800);',
    '  --border-blur: var(--raw-subtle-d);',
    '}',
    '',
    'body.d-light {',
    `  --accent-d: ${lightAccent.d};`,
    `  --accent: ${lightAccent.main};`,
    `  --accent-l: ${lightAccent.l};`,
    ...formatSemanticLines(lightPalette, lightSemantic),
    '',
    '  --content-d: var(--raw-gray-600);',
    '  --content: var(--raw-gray-700);',
    '  --content-l: var(--raw-gray-950);',
    '',
    '  --container-d: var(--raw-gray-100);',
    '  --container: var(--raw-gray-25);',
    '  --container-l: var(--raw-gray-15);',
    '',
    '  --separator: var(--raw-gray-200);',
    '  --highlight: var(--raw-gray-400);',
    '  --border-normal: var(--raw-gray-250);',
    '  --border-muted: var(--raw-gray-200);',
    '  --border-blur: var(--raw-subtle-l);',
    '}'
  ].join('\n');
}

function updateAll() {
  deriveTheme();
  applyDerived();
  if (exportBlock) exportBlock.code = buildExportCss();
}

function syncModeDefaults(mode) {
  const modeDefaults = getModeDefaults(mode);
  if (!state.customAccent) {
    state.accent = modeDefaults.accent;
    state.accentD = modeDefaults.accentD;
    state.accentL = modeDefaults.accentL;
    setPickerHex(accentPicker, state.accent);
  }

  selectAll('#semanticControls d-color-picker').forEach((picker) => {
    const key = picker.dataset.key;
    if (!state.customSemantic.has(key) && modeDefaults.semantic[key]) {
      state.semantic[key] = modeDefaults.semantic[key];
      setPickerHex(picker, state.semantic[key]);
    }
  });
}

function selectPreset(preset) {
  const isDefault = preset.name === 'default';
  const modeDefaults = getModeDefaults(state.mode);
  state.activePreset = preset.name;
  state.customAccent = !isDefault;
  state.accent = isDefault ? modeDefaults.accent : preset.accent;
  state.accentD = isDefault ? modeDefaults.accentD : preset.accentD;
  state.accentL = isDefault ? modeDefaults.accentL : preset.accentL;
  state.radius = parseFloat(preset.radius);
  state.container = preset.container || '#131313';

  setPickerHex(accentPicker, state.accent);
  setPickerHex(containerPicker, state.container);
  if (radiusSlider) radiusSlider.value = state.radius;

  selectAll('.preset-chip').forEach((chip) => {
    toggleClass('active', chip, chip.dataset.name === preset.name);
  });

  updateAll();
}

function resetToDefaults() {
  state.customSemantic.clear();
  const modeDefaults = getModeDefaults(state.mode);
  state.semantic = { ...modeDefaults.semantic };
  selectAll('#semanticControls d-color-picker').forEach((picker) => {
    const key = picker.dataset.key;
    if (modeDefaults.semantic[key]) setPickerHex(picker, modeDefaults.semantic[key]);
  });
  selectPreset(presets[0]);
}

function renderPresets() {
  presetList.replaceChildren();
  presets.forEach((p) => {
    const btn = document.createElement('button');
    btn.className = 'preset-chip lift';
    btn.dataset.name = p.name;
    if (p.name === state.activePreset) addClass('active', btn);

    const dot = document.createElement('span');
    dot.className = 'dot';
    dot.style.background = p.accent;

    const name = document.createElement('span');
    name.className = 'fs-08 text-content-l bold';
    name.textContent = p.name.toLowerCase();

    const tag = document.createElement('span');
    tag.className = 'tag';
    tag.textContent = p.radius;

    btn.append(dot, name, tag);
    listen(btn, 'click', () => selectPreset(p));
    presetList.appendChild(btn);
  });
}

function initControls() {
  if (radiusSlider) {
    radiusSlider.value = state.radius;
    const onRadius = (e) => {
      state.radius = parseFloat(readEventValue(e, radiusSlider) ?? 0.8);
      updateAll();
    };
    listen(radiusSlider, 'input', onRadius);
    listen(radiusSlider, 'change', onRadius);
  }

  bindPicker(containerPicker, (val) => {
    state.container = val;
    updateAll();
  });

  bindPicker(accentPicker, (val) => {
    state.customAccent = true;
    state.accent = val;
    state.accentD = modifyHex(val, { dl: -10, ds: -5 });
    state.accentL = modifyHex(val, { dl: 10, ds: 5 });
    state.activePreset = null;
    selectAll('.preset-chip').forEach((c) => removeClass('active', c));
    updateAll();
  });

  selectAll('#semanticControls d-color-picker').forEach((picker) => {
    const key = picker.dataset.key;
    bindPicker(picker, (val) => {
      state.customSemantic.add(key);
      state.semantic[key] = val;
      updateAll();
    });
  });
}

function applyThemeMode(mode) {
  state.mode = mode;
  const isLight = state.mode === 'light';
  toggleClass('d-light', document.body, isLight);
  toggleClass('d-dark', document.body, !isLight);
  syncModeDefaults(state.mode);
  updateAll();
}

function transitionThemeMode(mode) {
  if (mode === state.mode) return;
  const root = document.documentElement;
  const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  if (typeof document.startViewTransition !== 'function' || reducedMotion) {
    addClass('preload', root);
    applyThemeMode(mode);
    void document.body.offsetHeight;
    requestAnimationFrame(() => removeClass('preload', root));
    return;
  }

  const rect = modeSelect.getBoundingClientRect();
  const x = rect.left + rect.width / 2;
  const y = rect.top + rect.height / 2;
  const endRadius = Math.hypot(Math.max(x, window.innerWidth - x), Math.max(y, window.innerHeight - y));

  addClass('theme-transitioning', root);
  const transition = document.startViewTransition(() => {
    addClass('preload', root);
    applyThemeMode(mode);
    void document.body.offsetHeight;
  });

  transition.ready.then(() => {
    root.animate(
      { clipPath: [`circle(0px at ${x}px ${y}px)`, `circle(${endRadius}px at ${x}px ${y}px)`] },
      { duration: 540, easing: 'cubic-bezier(0.22, 1, 0.36, 1)', pseudoElement: '::view-transition-new(root)' }
    );
  }, (err) => {
    if (err?.name !== 'AbortError' && err?.name !== 'InvalidStateError') throw err;
  });

  transition.finished.finally(() => {
    removeClass('preload', root);
    removeClass('theme-transitioning', root);
  });
}

listen(modeSelect, 'change', (e) => {
  const val = readEventValue(e, modeSelect);
  if (val) transitionThemeMode(val);
});

listen(resetBtn, 'click', resetToDefaults);

listen(exportBtn, 'click', () => {
  exportBlock.scrollIntoView({ behavior: 'smooth', block: 'center' });
});

renderPresets();
initControls();
updateAll();