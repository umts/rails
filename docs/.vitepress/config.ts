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
        items: [{ text: "Linters", link: "/linters" }],
      },
    ],
    socialLinks: [{ icon: "github", link: "https://github.com/umts/rails" }],
  },
});
