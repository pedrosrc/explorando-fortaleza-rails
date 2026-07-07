import { Controller } from "@hotwired/stimulus"


export default class extends Controller {
  static targets = ["modal", "image"]

  connect() {
    this._onKeydown = this._handleKeydown.bind(this)
  }

  disconnect() {
    document.removeEventListener("keydown", this._onKeydown)
    this._unlockScroll()
  }

  open(event) {
    const src = event.currentTarget.dataset.lightboxSrc || event.currentTarget.src
    this.imageTarget.src = src

    this.modalTarget.classList.add("lightbox-visible")

    document.addEventListener("keydown", this._onKeydown)
    this._lockScroll()
  }

  close() {
    this.modalTarget.classList.remove("lightbox-visible")
    this.imageTarget.src = ""

    document.removeEventListener("keydown", this._onKeydown)
    this._unlockScroll()
  }

  closeOnBackdrop(event) {
    if (event.target === this.modalTarget) this.close()
  }

  _handleKeydown(event) {
    if (event.key === "Escape") this.close()
  }

  _lockScroll() {
    document.body.style.overflow = "hidden"
  }

  _unlockScroll() {
    document.body.style.overflow = ""
  }
}
