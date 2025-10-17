window.addEventListener("keydown", (e) => {
  if (e.target && (e.target.tagName === 'INPUT' || e.target.tagName === 'TEXTAREA')) return;
  if (e.key === 'k' && (e.metaKey || e.ctrlKey)) {
    e.preventDefault();
    const q = prompt('Spotlight: go to… plan/focus/tasks/strategy/ai/insights');
    if (!q) return;
    const m = {plan:'/plan', focus:'/focus', tasks:'/tasks', strategy:'/strategy', ai:'/ai', insights:'/insights'};
    if (m[q]) window.location.href = m[q];
  }
  if (e.key === 'g') {
    window.__workos_g = true;
    setTimeout(() => window.__workos_g = false, 600);
  } else if (window.__workos_g) {
    const m = {p:'/plan', f:'/focus', t:'/tasks', s:'/strategy', a:'/ai', i:'/insights'};
    const path = m[e.key];
    if (path) window.location.href = path;
    window.__workos_g = false;
  }
});

