// Показывает в футере, какая версия сейчас задеплоена (version.txt пишет deploy.sh на сервере)
(function () {
  const el = document.getElementById("deploy-info");
  if (!el) return;
  fetch("/version.txt?" + Date.now())
    .then((r) => (r.ok ? r.text() : Promise.reject()))
    .then((t) => { el.textContent = t.trim(); })
    .catch(() => { el.textContent = "local build"; });
})();
