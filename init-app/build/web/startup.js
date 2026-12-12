(() => {
  window.addEventListener('error', event => {
    if (event.target instanceof HTMLScriptElement &&
        event.target.id === 'flutter-loader') {
      window.sberigaStartup.fail(new Error('Network error loading bootstrap'));
    }
  }, true);
  const boot = document.getElementById('boot');
  const message = document.getElementById('boot-message');
  const retry = document.getElementById('boot-retry');
  const ru = navigator.language.toLowerCase().startsWith('ru');
  document.getElementById('boot-download').textContent = ru
    ? 'Скачать для Android · APK' : 'Download for Android · APK';
  const text = ru ? {
    engine: 'Загружаем интерфейс…', app: 'Открываем приложение…',
    slow: 'Загрузка занимает больше времени, чем обычно. Можно подождать или попробовать ещё раз.',
    failed: 'Не удалось загрузить приложение. Проверьте соединение и попробуйте ещё раз.',
    retrying: 'Соединение прервалось. Повторяем загрузку…', retry: 'Попробовать ещё раз',
  } : {
    engine: 'Loading the interface…', app: 'Opening the app…',
    slow: 'Loading is taking longer than usual. You can wait or try again.',
    failed: 'The app could not load. Check your connection and try again.',
    retrying: 'The connection was interrupted. Retrying…', retry: 'Try again',
  };
  const retryKey = 'sberiga_boot_retry_at';
  let finished = false;
  let retrying = false;
  const watchdog = setTimeout(() => {
    if (!finished && !retrying) {
      message.textContent = text.slow;
      retry.hidden = false;
    }
  }, 45000);
  retry.textContent = text.retry;
  retry.addEventListener('click', () => window.location.reload());
  window.sberigaStartup = {
    stage(name) {
      if (!finished && !retrying) message.textContent = text[name] || '';
    },
    fail(error) {
      if (finished || retrying) return;
      clearTimeout(watchdog);
      // Retry an interrupted resource load once, before any form is shown.
      // Never clear application storage or reload a slow, still-running boot.
      const networkFailure = /network|fetch|load failed|aborted/i.test(String(error));
      if (networkFailure && navigator.onLine) {
        try {
          const previous = Number(sessionStorage.getItem(retryKey)) || 0;
          if (Date.now() - previous > 120000) {
            sessionStorage.setItem(retryKey, String(Date.now()));
            retrying = true;
            message.textContent = text.retrying;
            setTimeout(() => window.location.reload(), 500);
            return;
          }
        } catch (_) { /* Storage restrictions must not hide recovery UI. */ }
      }
      message.textContent = text.failed;
      retry.hidden = false;
    },
  };
  window.addEventListener('flutter-first-frame', () => {
    finished = true;
    clearTimeout(watchdog);
    try { sessionStorage.removeItem(retryKey); } catch (_) {}
    boot.remove();
  }, { once: true });
})();
