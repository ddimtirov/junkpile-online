(() => {
  const dialog = document.querySelector("#contact-dialog");
  const openButtons = document.querySelectorAll(".contact-trigger");

  if (!dialog || openButtons.length === 0 || typeof dialog.showModal !== "function") {
    return;
  }

  const pageUrlField = dialog.querySelector('input[name="page-url"]');
  if (pageUrlField) {
    pageUrlField.value = window.location.href;
  }

  openButtons.forEach((button) => {
    button.addEventListener("click", () => dialog.showModal());
  });

  dialog.querySelectorAll(".contact-dialog-close, .contact-dialog-cancel").forEach((button) => {
    button.addEventListener("click", () => dialog.close());
  });

  dialog.addEventListener("click", (event) => {
    if (event.target === dialog) {
      dialog.close();
    }
  });
})();
