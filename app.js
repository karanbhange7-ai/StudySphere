const $ = (selector, scope = document) => scope.querySelector(selector);
const $$ = (selector, scope = document) => [...scope.querySelectorAll(selector)];

lucide.createIcons();

const today = new Date();
$('#dateLabel').textContent = today.toLocaleDateString('en-US', { weekday: 'long', month: 'long', day: 'numeric' });

const sidebar = $('#sidebar');
const overlay = $('#overlay');
$('#menuBtn').addEventListener('click', () => {
  sidebar.classList.add('open');
  overlay.classList.add('show');
});
overlay.addEventListener('click', () => {
  sidebar.classList.remove('open');
  overlay.classList.remove('show');
});

$$('.nav-item').forEach(item => item.addEventListener('click', () => {
  $$('.nav-item').forEach(nav => nav.classList.remove('active'));
  item.classList.add('active');
  sidebar.classList.remove('open');
  overlay.classList.remove('show');
  if (item.dataset.view !== 'dashboard') showToast(`${item.textContent.trim()} view selected`);
}));

$('#themeBtn').addEventListener('click', () => {
  document.body.classList.toggle('dark');
  const dark = document.body.classList.contains('dark');
  $('#themeBtn').innerHTML = `<i data-lucide="${dark ? 'sun' : 'moon'}"></i>`;
  lucide.createIcons();
});

const search = $('#globalSearch');
search.addEventListener('input', () => {
  const query = search.value.toLowerCase().trim();
  $$('.course-card').forEach(card => {
    card.style.display = card.dataset.search.includes(query) ? 'flex' : 'none';
  });
});

document.addEventListener('keydown', event => {
  if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === 'k') {
    event.preventDefault();
    search.focus();
  }
});

$$('.course-play').forEach(button => button.addEventListener('click', () => {
  const title = button.closest('.course-card').querySelector('h3').textContent;
  showToast(`Opening ${title}`);
}));

function updateTaskCount() {
  const remaining = $$('#taskList .task').filter(task => !task.querySelector('input').checked).length;
  $('#taskCount').textContent = remaining;
}

$('#taskList').addEventListener('change', updateTaskCount);

const dialog = $('#taskDialog');
function openTaskDialog() {
  dialog.showModal();
  setTimeout(() => $('#taskName').focus(), 50);
}
$('#addTaskBtn').addEventListener('click', openTaskDialog);
$('#smallAddTask').addEventListener('click', openTaskDialog);
$('#closeDialog').addEventListener('click', () => dialog.close());

$('#taskForm').addEventListener('submit', event => {
  event.preventDefault();
  const name = $('#taskName').value.trim();
  const time = $('#taskTime').value;
  if (!name) return;
  const displayTime = time ? new Date(`2000-01-01T${time}`).toLocaleTimeString('en-US', { hour: 'numeric', minute: '2-digit' }) : 'No due time';
  const label = document.createElement('label');
  label.className = 'task';
  label.innerHTML = `<input type="checkbox" /><span class="custom-check"></span><span><strong></strong><small>Today · ${displayTime}</small></span>`;
  label.querySelector('strong').textContent = name;
  $('#taskList').appendChild(label);
  $('#taskName').value = '';
  updateTaskCount();
  dialog.close();
  showToast('Task added');
});

function showToast(message) {
  const toast = $('#toast');
  toast.querySelector('span').textContent = message;
  toast.classList.add('show');
  clearTimeout(showToast.timer);
  showToast.timer = setTimeout(() => toast.classList.remove('show'), 2200);
}

$('#upgradeBtn').addEventListener('click', () => showToast('Plan options opened'));
$('.notification-btn').addEventListener('click', () => showToast('You are all caught up'));
$('.text-btn').addEventListener('click', () => showToast('Showing all courses'));
