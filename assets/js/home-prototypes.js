// PROTOTYPE ONLY: behaviour for the homepage design variants in _includes/home-prototypes.
document.addEventListener("DOMContentLoaded", () => {
  const reduced = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

  document.querySelectorAll(".hp-a").forEach((root) => {
    const screen = root.querySelector("[data-hp-a-screen]");
    const caption = root.querySelector("[data-hp-a-caption]");
    const buttons = root.querySelectorAll(".hp-a-tracks button");
    const pick = (button) => {
      buttons.forEach((b) => b.setAttribute("aria-pressed", String(b === button)));
      screen.src = button.dataset.screen;
      caption.textContent = `Fig. ${button.querySelector(".hp-a-tracks__no").textContent} — ${button.querySelector(".hp-a-tracks__name span").textContent}`;
      if (window.innerWidth < 900) screen.scrollIntoView({ behavior: reduced ? "auto" : "smooth", block: "center" });
    };
    buttons.forEach((button) => {
      button.addEventListener("click", () => pick(button));
      button.addEventListener("pointerenter", (event) => { if (event.pointerType === "mouse") pick(button); });
    });
  });

  document.querySelectorAll("[data-hp-b]").forEach((root) => {
    const washes = root.querySelectorAll("[data-hp-b-wash]");
    const covers = root.querySelectorAll("[data-hp-b-cover]");
    const now = root.querySelector("[data-hp-b-now]");
    const titles = JSON.parse(document.getElementById("hp-b-titles")?.textContent || "[]");
    if (reduced || washes.length < 2) return;
    let index = 0;
    setInterval(() => {
      if (document.hidden) return;
      index = (index + 1) % washes.length;
      washes.forEach((w, i) => w.classList.toggle("is-active", i === index));
      covers.forEach((c, i) => c.classList.toggle("is-active", i === index));
      if (titles[index]) now.textContent = titles[index];
    }, 4500);
  });

  document.querySelectorAll("[data-hp-c]").forEach((root) => {
    const records = root.querySelectorAll("[data-hp-c-record]");
    const check = root.querySelector("[data-hp-c-check]");
    const title = root.querySelector("[data-hp-c-check-title]");
    const detail = root.querySelector("[data-hp-c-check-detail]");
    const icon = root.querySelector(".hp-c-check__icon i");
    records.forEach((record) => {
      record.addEventListener("click", () => {
        records.forEach((r) => r.setAttribute("aria-pressed", String(r === record)));
        const owned = record.dataset.owned === "true";
        check.dataset.state = owned ? "owned" : "new";
        icon.className = owned ? "fas fa-check" : "fas fa-plus";
        title.textContent = owned ? "Already in your collection" : "Not in your collection yet";
        detail.textContent = `${record.dataset.title} — ${record.dataset.artist}, ${record.dataset.year}. ${owned ? "Leave it in the crate." : "Add it, or save it to your wantlist."}`;
      });
    });
    records[0]?.click();
  });

  document.querySelectorAll("[data-hp-d]").forEach((root) => {
    const shots = root.querySelectorAll("[data-hp-d-shot]");
    const chapters = root.querySelectorAll("[data-hp-d-chapter]");
    const update = () => {
      const middle = window.innerHeight / 2;
      let current = chapters[0];
      chapters.forEach((chapter) => { if (chapter.getBoundingClientRect().top < middle) current = chapter; });
      shots.forEach((shot) => shot.classList.toggle("is-active", shot.dataset.hpDShot === current.dataset.hpDChapter));
    };
    window.addEventListener("scroll", update, { passive: true });
    update();

    const tabs = [...root.querySelectorAll("[data-hp-d-tab]")];
    const select = (tab) => {
      tabs.forEach((t) => {
        const on = t === tab;
        t.setAttribute("aria-selected", String(on));
        t.tabIndex = on ? 0 : -1;
        document.getElementById(t.getAttribute("aria-controls")).hidden = !on;
      });
      tab.focus();
    };
    tabs.forEach((tab, i) => {
      tab.addEventListener("click", () => select(tab));
      tab.addEventListener("keydown", (event) => {
        if (event.key === "ArrowRight") select(tabs[(i + 1) % tabs.length]);
        if (event.key === "ArrowLeft") select(tabs[(i - 1 + tabs.length) % tabs.length]);
      });
    });
  });
});
