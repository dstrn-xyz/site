const BENCHMARKS_DATA = [
  {
    dframework: '1.32m req/s',
    dframeworkWidth: '100%',
    uwebsockets: '1.07m req/s',
    uwebsocketsWidth: '81%',
    fastify: '206.4k req/s',
    fastifyWidth: '16%',
    express: '35.1k req/s',
    expressWidth: '3%',
    fastifyCount: '6.4',
    expressCount: '37.6'
  },
  {
    dframework: '52.6k req/s',
    dframeworkWidth: '100%',
    uwebsockets: '33.0k req/s',
    uwebsocketsWidth: '63%',
    fastify: '28.4k req/s',
    fastifyWidth: '54%',
    express: '15.4k req/s',
    expressWidth: '29%',
    fastifyCount: '1.9',
    expressCount: '3.4'
  }
];

function startStateToggle(selector, intervalMs) {
  const el = select(selector);
  if (!el) return;
  setInterval(() => {
    if (el.closest('[d-paused]')) return;
    const cur = el.getAttribute('data-state');
    el.setAttribute('data-state', cur === 'on' ? 'off' : 'on');
  }, intervalMs);
}

function initWireCounter() {
  const counter = select('.counter .n');
  const pulseBtn = select('.btn-wire.pulse') || select('.pulse');
  if (!pulseBtn || !counter) return;

  let counterVal = 0;
  function onPulseAnim(e) {
    if (e.animationName !== 'btnPulse') return;
    setTimeout(() => {
      if (counter.closest('[d-paused]')) return;
      counterVal += 1;
      counter.textContent = counterVal;
    }, 68);
  }

  listen(pulseBtn, 'animationstart', onPulseAnim);
  listen(pulseBtn, 'animationiteration', onPulseAnim);
}

function populateMarquee() {
  const features = window.__MARQUEE_FEATURES__ || [];
  const targets = selectAll('#marquee-a, #marquee-b');
  targets.forEach((target) => {
    const frag = document.createDocumentFragment();
    features.forEach((label) => {
      const chip = document.createElement('span');
      chip.className = 'chip flex-column flex-center text-center g-05 fs-09 text-content';
      chip.textContent = label;
      frag.appendChild(chip);
    });
    target.appendChild(frag);
  });
}

function animateCount(el) {
  const target = parseFloat(el.dataset.count);
  const suffix = el.dataset.suffix ?? '';
  const duration = 1200;
  const start = performance.now();

  function step(now) {
    const progress = Math.min((now - start) / duration, 1);
    const eased = 1 - Math.pow(1 - progress, 3);
    el.textContent = `${(target * eased).toFixed(1)}${suffix}`;
    if (progress < 1) requestAnimationFrame(step);
  }

  requestAnimationFrame(step);
}

function initLayersToggle() {
  const layersToggle = select('#layersToggle');
  const panels = selectAll('[data-layer-panel]');
  if (!layersToggle || !panels.length) return;

  listen(layersToggle, 'change', ({ detail }) => {
    panels.forEach((panel, index) => {
      toggleClass('d-none', panel, index !== detail);
    });
  });
}

function initBenchmarksToggle() {
  const benchToggle = select('#benchmarksToggle');
  if (!benchToggle) return;

  const els = {
    dframeworkVal: select('#benchDframeworkVal'),
    dframeworkFill: select('#benchDframeworkFill'),
    uwsVal: select('#benchUwsVal'),
    uwsFill: select('#benchUwsFill'),
    fastifyVal: select('#benchFastifyVal'),
    fastifyFill: select('#benchFastifyFill'),
    expressVal: select('#benchExpressVal'),
    expressFill: select('#benchExpressFill'),
    fastifyMult: select('#benchFastifyMult'),
    expressMult: select('#benchExpressMult')
  };

  listen(benchToggle, 'change', ({ detail }) => {
    const data = BENCHMARKS_DATA[detail] ?? BENCHMARKS_DATA[0];
    els.dframeworkVal.textContent = data.dframework;
    els.dframeworkFill.style.width = data.dframeworkWidth;
    els.uwsVal.textContent = data.uwebsockets;
    els.uwsFill.style.width = data.uwebsocketsWidth;
    els.fastifyVal.textContent = data.fastify;
    els.fastifyFill.style.width = data.fastifyWidth;
    els.expressVal.textContent = data.express;
    els.expressFill.style.width = data.expressWidth;
    els.fastifyMult.dataset.count = data.fastifyCount;
    els.expressMult.dataset.count = data.expressCount;
    animateCount(els.fastifyMult);
    animateCount(els.expressMult);
  });
}

function initBenchmarkReveal() {
  const section = select('#benchmarks');
  if (!section) return;

  const observer = new IntersectionObserver((entries) => {
    const visible = entries.some((entry) => entry.isIntersecting);
    if (!visible) return;
    selectAll('.bar-fill', section).forEach((bar, index) => {
      setTimeout(() => addClass('is-visible', bar), index * 110);
    });
    selectAll('[data-count]', section).forEach(animateCount);
    observer.disconnect();
  }, { threshold: 0.35 });

  observer.observe(section);
}

function initRevealOnScroll() {
  const targets = selectAll('.reveal');
  const observer = new IntersectionObserver((entries) => {
    entries.forEach((entry) => {
      if (!entry.isIntersecting) return;
      addClass('is-visible', entry.target);
      observer.unobserve(entry.target);
    });
  }, { threshold: 0.15 });

  targets.forEach((target) => observer.observe(target));
}

function collectTextNodes(root) {
  const entries = [];
  const walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
  let node = walker.nextNode();
  while (node) {
    if (node.textContent.length > 0) {
      entries.push({ node, full: node.textContent });
    }
    node = walker.nextNode();
  }
  return entries;
}

function waitAgent(ms, root) {
  return new Promise((resolve) => {
    let remaining = ms;
    function step() {
      if (!root.isConnected) return resolve(false);
      if (root.closest('[d-paused]')) {
        setTimeout(step, 180);
        return;
      }
      if (remaining <= 0) return resolve(true);
      const slice = Math.min(40, remaining);
      remaining -= slice;
      setTimeout(step, slice);
    }
    step();
  });
}

async function streamEntry(entry, caret, root) {
  let offset = 0;
  while (offset < entry.full.length) {
    offset = Math.min(entry.full.length, offset + 2);
    entry.node.textContent = entry.full.slice(0, offset);
    entry.node.parentNode.insertBefore(caret, entry.node.nextSibling);
    if (!await waitAgent(22, root)) return false;
  }
  return true;
}

async function streamFileNodes(entries, caret, root) {
  for (const entry of entries) {
    if (!await streamEntry(entry, caret, root)) return false;
  }
  caret.remove();
  return true;
}

function setFileDoneIcon(stateEl) {
  stateEl.textContent = '';
  const icon = document.createElement('i');
  icon.className = 'dstrn-check';
  stateEl.appendChild(icon);
}

async function typePromptInComposer(inputBox, inputText, sendBtn, caret, root) {
  const prompt = inputText.dataset.prompt || '';
  const placeholder = inputText.dataset.placeholder || '';
  addClass('is-typing', inputBox);
  inputText.textContent = '';

  const textNode = document.createTextNode('');
  inputText.append(textNode, caret);

  let offset = 0;
  while (offset < prompt.length) {
    offset = Math.min(prompt.length, offset + 3);
    textNode.textContent = prompt.slice(0, offset);
    if (!await waitAgent(24, root)) return false;
  }

  addClass('is-ready', sendBtn);
  if (!await waitAgent(240, root)) return false;

  addClass('is-sending', sendBtn);
  if (!await waitAgent(160, root)) return false;

  caret.remove();
  removeClass('is-sending', sendBtn);
  removeClass('is-ready', sendBtn);
  removeClass('is-typing', inputBox);
  inputText.textContent = placeholder;
  return true;
}

function createFeedScroller(feed) {
  let active = false;
  let current = 0;

  function step() {
    if (!active || !feed.isConnected) return;
    const target = Math.max(0, feed.scrollHeight - feed.clientHeight);
    current += (target - current) * 0.14;
    if (Math.abs(target - current) < 0.4) current = target;
    feed.scrollTop = current;
    requestAnimationFrame(step);
  }

  return {
    start() {
      if (active) return;
      active = true;
      current = feed.scrollTop;
      requestAnimationFrame(step);
    },
    reset() {
      active = false;
      current = 0;
      feed.scrollTop = 0;
    }
  };
}

function resetAgentFlow(state, scroller) {
  const { root, userMsg, assistantMsg, think, thinkLabel, thoughts, files, reply, inputBox, inputText, sendBtn } = state;
  scroller.reset();
  removeClass('is-visible', userMsg);
  removeClass('is-visible', assistantMsg);
  removeClass('is-visible', reply);
  removeClass('is-done', think);
  addClass('is-thinking', think);
  thinkLabel.textContent = thinkLabel.dataset.thinking || '';
  thoughts.forEach((el) => removeClass('is-visible', el));
  files.forEach(({ el, stateEl, entries }) => {
    removeClass('is-visible', el);
    removeClass('is-writing', el);
    removeClass('is-written', el);
    stateEl.textContent = '';
    entries.forEach((entry) => { entry.node.textContent = ''; });
  });
  removeClass('is-typing', inputBox);
  removeClass('is-ready', sendBtn);
  removeClass('is-sending', sendBtn);
  inputText.textContent = inputText.dataset.placeholder || '';
  removeClass('is-resetting', root);
}

async function runAgentCycle(state, scroller, caret) {
  const { root } = state;
  resetAgentFlow(state, scroller);
  if (!await waitAgent(360, root)) return false;
  if (!await typePromptInComposer(state.inputBox, state.inputText, state.sendBtn, caret, root)) return false;

  scroller.start();
  addClass('is-visible', state.userMsg);
  if (!await waitAgent(360, root)) return false;

  addClass('is-visible', state.assistantMsg);
  if (!await waitAgent(320, root)) return false;

  for (const thought of state.thoughts) {
    addClass('is-visible', thought);
    if (!await waitAgent(700, root)) return false;
  }

  if (!await waitAgent(440, root)) return false;
  removeClass('is-thinking', state.think);
  addClass('is-done', state.think);
  state.thinkLabel.textContent = state.thinkLabel.dataset.done || '';
  if (!await waitAgent(280, root)) return false;

  for (const file of state.files) {
    addClass('is-visible', file.el);
    addClass('is-writing', file.el);
    file.stateEl.textContent = file.stateEl.dataset.writing || '';
    if (!await streamFileNodes(file.entries, caret, root)) return false;
    removeClass('is-writing', file.el);
    addClass('is-written', file.el);
    setFileDoneIcon(file.stateEl);
    if (!await waitAgent(300, root)) return false;
  }

  addClass('is-visible', state.reply);
  if (!await waitAgent(3400, root)) return false;
  addClass('is-resetting', root);
  return waitAgent(380, root);
}

async function initAgentFlow() {
  const root = select('#agentFlow');
  if (!root) return;

  const state = {
    root,
    feed: select('.agent-feed', root),
    userMsg: select('.agent-msg-user', root),
    assistantMsg: select('.agent-msg-assistant', root),
    think: select('.agent-think', root),
    thinkLabel: select('.agent-think-label', root),
    thoughts: Array.from(selectAll('.agent-thought', root)),
    reply: select('.agent-reply', root),
    inputBox: select('.agent-input-box', root),
    inputText: select('.agent-input-text', root),
    sendBtn: select('.agent-send', root),
    files: Array.from(selectAll('.agent-file', root)).map((el) => ({
      el,
      stateEl: select('.agent-file-state', el),
      entries: collectTextNodes(select('code', el))
    }))
  };

  const scroller = createFeedScroller(state.feed);
  const caret = document.createElement('span');
  caret.className = 'agent-caret';

  while (root.isConnected) {
    if (!await runAgentCycle(state, scroller, caret)) return;
  }
}

startStateToggle('.query', 2800);
startStateToggle('.spa', 3200);
initWireCounter();
populateMarquee();
initLayersToggle();
initBenchmarksToggle();
initBenchmarkReveal();
initRevealOnScroll();
initAgentFlow();