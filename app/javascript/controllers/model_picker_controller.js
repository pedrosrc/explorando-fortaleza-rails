import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["provider", "modelList"]
  static values = { modelsByProvider: Object }

  connect() {
    this.refresh()
  }

  refresh() {
    const models = this.modelsByProviderValue[this.providerTarget.value] || []
    this.modelListTarget.innerHTML = models.map((model) => `<option value="${model}"></option>`).join("")
  }
}
