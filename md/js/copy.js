// Add a "Copy" button to the top right corner of every code block. Without JavaScript,
// or where the browser offers no clipboard, the page shows no button.
if (navigator.clipboard) {
  const copyIcon = '<rect x="9" y="9" width="11" height="11" rx="2" /><path d="M5 15V6a2 2 0 0 1 2-2h9" />';
  const doneIcon = '<path d="M5 13l4 4L19 7" />';
  const failedIcon = '<path d="M6 6l12 12M18 6L6 18" />';

  // Tells screen readers what happened, since the icon does not.
  const status = document.createElement("span");
  status.className = "visually-hidden";
  status.setAttribute("role", "status");
  document.body.append(status);

  for (const pre of document.querySelectorAll("main pre")) {
    // Highlighted blocks come in a div, which is the element that scrolls.
    const block = pre.parentElement.matches("div.sourceCode") ? pre.parentElement : pre;
    const wrapper = document.createElement("div");
    wrapper.className = "code-block";
    const button = document.createElement("button");
    button.type = "button";
    button.className = "copy-button";
    button.title = "Copy to clipboard";
    button.setAttribute("aria-label", "Copy code to clipboard");
    button.innerHTML = `<svg viewBox="0 0 24 24" aria-hidden="true">${copyIcon}</svg>`;
    block.before(wrapper);
    wrapper.append(block, button);

    const icon = button.firstElementChild;
    let timer = 0;
    const show = (shape, message) => {
      icon.innerHTML = shape;
      status.textContent = message;
      clearTimeout(timer);
      timer = setTimeout(() => {
        icon.innerHTML = copyIcon;
        status.textContent = "";
      }, 2000);
    };
    button.addEventListener("click", () => {
      navigator.clipboard.writeText((pre.querySelector("code") ?? pre).textContent).then(
        () => show(doneIcon, "Copied"),
        () => show(failedIcon, "Copying failed"),
      );
    });
  }
}
