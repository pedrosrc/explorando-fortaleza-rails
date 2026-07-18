import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["name", "content", "button", "modal", "modalName"]
  static values = { url: String }

  openModal() {
    const name = this.nameTarget.value.trim()

    if (!name) {
      alert("Informe o nome do lugar antes de gerar a descrição.")
      return
    }

    this.modalNameTarget.textContent = name
    this.modalTarget.classList.add("confirm-modal-visible")
  }

  closeModal() {
    this.modalTarget.classList.remove("confirm-modal-visible")
  }

  closeOnBackdrop(event) {
    if (event.target === this.modalTarget) this.closeModal()
  }

  async confirmGenerate() {
    const name = this.nameTarget.value.trim()
    this.closeModal()

    const originalLabel = this.buttonTarget.textContent
    this.buttonTarget.disabled = true
    this.buttonTarget.textContent = "Gerando..."

    try {
      const response = await fetch(this.urlValue, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content
        },
        body: JSON.stringify({ name })
      })

      const data = await response.json()

      if (!response.ok) {
        alert(data.error || "Não foi possível gerar a descrição.")
        return
      }

      this.contentTarget.value = data.content
    } catch (error) {
      alert("Não foi possível gerar a descrição. Verifique sua conexão e tente novamente.")
    } finally {
      this.buttonTarget.disabled = false
      this.buttonTarget.textContent = originalLabel
    }
  }
}
