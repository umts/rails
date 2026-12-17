import { defineConfig } from "vitepress";

export default defineConfig({
  base: "./",
  title: "umts-rails",
  description: "Common UMTS Rails components.",
  themeConfig: {
    search: { provider: "local" },
    nav: [],
    sidebar: [
      {
        text: "Setup",
        items: [{ text: "Installation", link: "/installation" }],
      },
      {
        text: "Reference",
        items: [
          { text: "Development tools", link: "/development-tools" },
          { text: "Error pages", link: "/error-pages" },
          { text: "Flash helpers", link: "/flash-helpers" },
          { text: "Layouts", link: "/layouts" },
          { text: "Styles", link: "/styles" },
        ],
      },
    ],
    socialLinks: [{ icon: "github", link: "https://github.com/umts/rails" }],
  },
});
