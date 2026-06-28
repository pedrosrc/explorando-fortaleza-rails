import { Controller } from "@hotwired/stimulus"

// Conecta ao elemento: data-controller="mobile-menu"
// Targets:
//   data-mobile-menu-target="menu"        → painel deslizante
//   data-mobile-menu-target="iconOpen"    → ícone hamburger
//   data-mobile-menu-target="iconClose"   → ícone X
//   data-mobile-menu-target="backdrop"    → overlay escuro
//   data-mobile-menu-target="toggle"      → botão de alternância (para aria-expanded)
export default class extends Controller {
  static targets = ["menu", "iconOpen", "iconClose", "backdrop", "toggle"]

  connect() {
    this._open = false
    this._onKeydown = this._handleKeydown.bind(this)
    document.addEventListener("keydown", this._onKeydown)
  }

  disconnect() {
    document.removeEventListener("keydown", this._onKeydown)
    this._unlockScroll()
  }

  toggle() {
    this._open ? this.close() : this.open()
  }

  open() {
    this._open = true

    // Exibe o painel e o backdrop
    this.menuTarget.classList.remove("hidden")
    // Aguarda um frame para a transição funcionar
    requestAnimationFrame(() => {
      this.menuTarget.classList.add("menu-open")
      if (this.hasBackdropTarget) {
        this.backdropTarget.classList.remove("hidden")
        requestAnimationFrame(() => this.backdropTarget.classList.add("backdrop-visible"))
      }
    })

    // Troca os ícones
    if (this.hasIconOpenTarget)  this.iconOpenTarget.classList.add("hidden")
    if (this.hasIconCloseTarget) this.iconCloseTarget.classList.remove("hidden")

    // Atualiza aria
    if (this.hasToggleTarget) this.toggleTarget.setAttribute("aria-expanded", "true")

    this._lockScroll()
  }

  close() {
    this._open = false

    this.menuTarget.classList.remove("menu-open")
    if (this.hasBackdropTarget) {
      this.backdropTarget.classList.remove("backdrop-visible")
    }

    this.menuTarget.addEventListener("transitionend", () => {
      if (!this._open) {
        this.menuTarget.classList.add("hidden")
        if (this.hasBackdropTarget) this.backdropTarget.classList.add("hidden")
      }
    }, { once: true })

    // Restaura os ícones
    if (this.hasIconOpenTarget)  this.iconOpenTarget.classList.remove("hidden")
    if (this.hasIconCloseTarget) this.iconCloseTarget.classList.add("hidden")

    // Atualiza aria
    if (this.hasToggleTarget) this.toggleTarget.setAttribute("aria-expanded", "false")

    this._unlockScroll()
  }

  // Fecha ao clicar no backdrop
  closeOnBackdrop(event) {
    if (event.target === this.backdropTarget) this.close()
  }

  // Fecha ao clicar em qualquer link dentro do menu
  closeOnLink() {
    this.close()
  }

  _handleKeydown(event) {
    if (event.key === "Escape" && this._open) this.close()
  }

  _lockScroll() {
    document.body.style.overflow = "hidden"
  }

  _unlockScroll() {
    document.body.style.overflow = ""
  }
}
