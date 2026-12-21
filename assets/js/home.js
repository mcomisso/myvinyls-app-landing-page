// Homepage: pinned feature screen that follows the chapter in view, and press review tabs.
document.addEventListener("DOMContentLoaded", () => {
  document.querySelectorAll("[data-chapters]").forEach((root) => {
    const shots = root.querySelectorAll("[data-chapter-shot]");
    const chapters = root.querySelectorAll("[data-chapter]");
    if (!shots.length || !chapters.length) return;
    let frame = 0;
    const update = () => {
      frame = 0;
      const middle = window.innerHeight / 2;
      let current = chapters[0];
      chapters.forEach((chapter) => {
        if (chapter.getBoundingClientRect().top < middle) current = chapter;
      });
      shots.forEach((shot) => shot.classList.toggle("is-active", shot.dataset.chapterShot === current.dataset.chapter));
    };
    window.addEventListener("scroll", () => { if (!frame) frame = requestAnimationFrame(update); }, { passive: true });
    update();
  });

  document.querySelectorAll("[data-press-tabs]").forEach((root) => {
    const tabs = [...root.querySelectorAll("[data-press-tab]")];
    const select = (tab, focus) => {
      tabs.forEach((t) => {
        const on = t === tab;
        t.setAttribute("aria-selected", String(on));
        t.tabIndex = on ? 0 : -1;
        document.getElementById(t.getAttribute("aria-controls")).hidden = !on;
      });
      if (focus) tab.focus();
    };
    tabs.forEach((tab, i) => {
      tab.addEventListener("click", () => select(tab, false));
      tab.addEventListener("keydown", (event) => {
        const step = { ArrowRight: 1, ArrowLeft: -1 }[event.key];
        if (step) select(tabs[(i + step + tabs.length) % tabs.length], true);
        if (event.key === "Home") select(tabs[0], true);
        if (event.key === "End") select(tabs[tabs.length - 1], true);
      });
    });
  });
});
