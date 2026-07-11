// Reveal on scroll
const observer = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add('visible');
    }
  });
}, { threshold: 0.1 });

document.querySelectorAll('.reveal').forEach(el => observer.observe(el));

// In-page anchors: scroll instead of opening a new tab (base target="_blank")
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
  anchor.addEventListener('click', function (e) {
    e.preventDefault();
    const href = this.getAttribute('href');
    if (href.length < 2) return;
    const target = document.querySelector(href);
    if (target) target.scrollIntoView({ behavior: 'smooth' });
  });
});

// --- Projects rendering ---

const CARD_ARROW = '<svg fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3"/></svg>';
const SPLIT_ARROW = '<svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M7 17L17 7M17 7H7M17 7v10"/></svg>';

function esc(value) {
  return String(value)
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;');
}

function projectLink(project) {
  return project.demo || project.repo || '#';
}

function renderSingle(project) {
  const tag = project.tag ? `<span class="card-tag">${esc(project.tag)}</span>` : '';
  return `
    <article class="card reveal">
      ${tag}
      <h3 class="card-title">${esc(project.name)}</h3>
      <p class="card-desc">${esc(project.description || '')}</p>
      <a href="${esc(projectLink(project))}" class="card-link">
        Visit site
        ${CARD_ARROW}
      </a>
    </article>`;
}

function renderHalf(project, side) {
  const label = project.label ? `<span class="split-label">${esc(project.label)}</span>` : '';
  return `
    <a href="${esc(projectLink(project))}" class="split-half ${side}" aria-label="View ${esc(project.name)}">
      ${label}
      <span class="split-title">${esc(project.name)}</span>
      <span class="split-arrow">${SPLIT_ARROW}</span>
    </a>`;
}

function renderSplit(card) {
  const [left, right] = card.split;
  const desc = card.description ? `<div class="shared-desc">${esc(card.description)}</div>` : '';
  return `
    <article class="card double reveal">
      <div class="split-container">
        ${renderHalf(left, 'left')}
        ${renderHalf(right, 'right')}
      </div>
      ${desc}
    </article>`;
}

async function loadProjects() {
  const grid = document.querySelector('.projects-grid');
  const count = document.getElementById('projects-count');
  try {
    const response = await fetch('projects.json');
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    const cards = await response.json();
    grid.innerHTML = cards.map(card => card.split ? renderSplit(card) : renderSingle(card)).join('');
    if (count) count.textContent = `${String(cards.length).padStart(2, '0')} works`;
    grid.querySelectorAll('.reveal').forEach(el => observer.observe(el));
  } catch (error) {
    grid.innerHTML = '<p class="card-desc">Could not load projects — browse them on <a href="https://github.com/smiler25">GitHub</a> instead.</p>';
    console.error('Failed to load projects:', error);
  }
}

loadProjects();
