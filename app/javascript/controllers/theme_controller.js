import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    const theme = localStorage.getItem("portfolio_theme") || "light"
    this.setTheme(theme)
  }

  toggle() {
    const nextTheme = document.body.classList.contains("dark-mode") ? "light" : "dark"
    this.setTheme(nextTheme)
  }

  setTheme(theme) {
    document.documentElement.dataset.theme = theme
    document.body.classList.toggle("dark-mode", theme === "dark")
    localStorage.setItem("portfolio_theme", theme)
  }
