(() => {
    const root = document.documentElement;
    const storageKey = "ayuniya-theme";
    const savedTheme = window.localStorage.getItem(storageKey);

    root.dataset.theme = savedTheme === "dark" ? "dark" : "light";

    const updateThemeButtons = () => {
        const isDark = root.dataset.theme === "dark";
        document.querySelectorAll("[data-theme-toggle]").forEach((button) => {
            button.setAttribute("aria-pressed", String(isDark));
            button.setAttribute("aria-label", `Switch to ${isDark ? "light" : "dark"} mode`);
            const icon = button.querySelector(".theme-toggle-icon");
            const label = button.querySelector(".theme-toggle-label");
            if (icon) icon.textContent = isDark ? "☀" : "☾";
            if (label) label.textContent = `${isDark ? "Light" : "Dark"} mode`;
        });
    };

    document.addEventListener("click", (event) => {
        const button = event.target.closest("[data-theme-toggle]");
        if (!button) return;

        root.dataset.theme = root.dataset.theme === "dark" ? "light" : "dark";
        window.localStorage.setItem(storageKey, root.dataset.theme);
        updateThemeButtons();
    });

    document.addEventListener("DOMContentLoaded", updateThemeButtons);
})();
