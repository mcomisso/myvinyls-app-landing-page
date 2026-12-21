// Homepage: pinned feature screen that follows the chapter in view.
document.addEventListener("DOMContentLoaded", () => {
  document.querySelectorAll("[data-chapters]").forEach((root) => {
    const shots = root.querySelectorAll("[data-chapter-shot]");
    const chapters = root.querySelectorAll("[data-chapter]");
    if (!shots.length || !chapters.length) return;
    root.classList.add("has-screens");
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
    window.addEventListener("resize", update);
    update();
  });
});
