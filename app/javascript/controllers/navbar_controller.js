import { Controller } from "@hotwired/stimulus"

// Мобильная шапка: две раскрывающиеся панели — меню (#mainNavbar) и контакты
// (#mobileTopbar). Открыта может быть только одна: при открытии одной вторая закрывается.
// Connects to data-controller="navbar"
export default class extends Controller {
  static targets = ["icon"]

  connect() {
    this.collapse = document.getElementById("mainNavbar")
    this.topbar = document.getElementById("mobileTopbar")
    if (!this.collapse) return

    this.showHandler = () => {
      this.toggleIcon(true)
      this.hide(this.topbar)
    }
    this.hideHandler = () => this.toggleIcon(false)
    this.topbarShowHandler = () => this.hide(this.collapse)

    this.collapse.addEventListener("show.bs.collapse", this.showHandler)
    this.collapse.addEventListener("hide.bs.collapse", this.hideHandler)
    this.topbar?.addEventListener("show.bs.collapse", this.topbarShowHandler)
  }

  disconnect() {
    if (!this.collapse) return
    this.collapse.removeEventListener("show.bs.collapse", this.showHandler)
    this.collapse.removeEventListener("hide.bs.collapse", this.hideHandler)
    this.topbar?.removeEventListener("show.bs.collapse", this.topbarShowHandler)
  }

  toggleIcon(isOpen) {
    this.iconTarget.classList.toggle("bi-list", !isOpen)
    this.iconTarget.classList.toggle("bi-x-lg", isOpen)
  }

  // Закрыть панель, если она открыта (toggle: false — не открывать при создании экземпляра)
  hide(element) {
    if (!element?.classList.contains("show")) return
    window.bootstrap?.Collapse.getOrCreateInstance(element, { toggle: false }).hide()
  }
}
