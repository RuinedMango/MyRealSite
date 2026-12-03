import "./style.css";

import htmx from "htmx.org";
import Alpine from "alpinejs";

declare global {
  interface Window {
    Alpine: typeof Alpine;
    htmx: typeof htmx;
  }
}

window.htmx = htmx;
window.Alpine = Alpine;

const THEMES = ["night", "pixel", "yokai"] as const;
type Theme = (typeof THEMES)[number];

const THEME_STORAGE_KEY = "ruinedmango-theme";
const THEME_COLORS: Record<Theme, string> = {
  night: "#050608",
  pixel: "#0b0d1a",
  yokai: "#0e1013",
};

function isTheme(value: unknown): value is Theme {
  return typeof value === "string" && (THEMES as readonly string[]).includes(value);
}

function currentTheme(): Theme {
  const theme = document.documentElement.dataset.theme;
  return isTheme(theme) ? theme : "night";
}

function applyTheme(theme: Theme, persist: boolean): void {
  document.documentElement.dataset.theme = theme;

  if (persist) {
    try {
      localStorage.setItem(THEME_STORAGE_KEY, theme);
    } catch {
      // Storage can be unavailable in private contexts. The switch still works
      // for this page; the preference just will not survive a reload.
    }
  }

  document.querySelectorAll<HTMLElement>("[data-theme-switch]").forEach((switcher) => {
    switcher.dataset.activeTheme = theme;
    switcher.querySelectorAll<HTMLInputElement>("[data-theme-input]").forEach((input) => {
      input.checked = input.value === theme;
    });
  });

  const themeColor = document.querySelector<HTMLMetaElement>('meta[name="theme-color"]');
  if (themeColor) {
    themeColor.content = THEME_COLORS[theme];
  }
}

function syncThemeControls(): void {
  applyTheme(currentTheme(), false);
}

document.addEventListener("change", (event) => {
  const target = event.target;
  if (!(target instanceof HTMLInputElement) || !target.matches("[data-theme-input]")) return;
  if (isTheme(target.value)) applyTheme(target.value, true);
});

// The titlebar is swapped in by HTMX. Re-sync after a swap and also watch for
// the switcher itself: depending on import order, HTMX can finish its first
// swap before this module attaches its listener.
document.body.addEventListener("htmx:afterSwap", syncThemeControls);

const themeObserver = new MutationObserver((mutations) => {
  for (const mutation of mutations) {
    for (const node of mutation.addedNodes) {
      if (
        node instanceof Element &&
        (node.matches("[data-theme-switch]") || node.querySelector("[data-theme-switch]"))
      ) {
        syncThemeControls();
        return;
      }
    }
  }
});

themeObserver.observe(document.body, { childList: true, subtree: true });

window.addEventListener("storage", (event) => {
  if (event.key !== THEME_STORAGE_KEY || !isTheme(event.newValue)) return;
  applyTheme(event.newValue, false);
});

syncThemeControls();

Alpine.start();
