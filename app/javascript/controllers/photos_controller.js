import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["list", "template"]

  add() {
    const content = this.templateTarget.innerHTML.replace(/NEW_RECORD/g, Date.now())
    this.listTarget.insertAdjacentHTML("beforeend", content)
  }

  remove(event) {
    const wrapper = event.target.closest("[data-photo-field]")
    if (!wrapper) return

    const destroyInput = wrapper.querySelector("input[data-destroy-field]")
    if (destroyInput) {
      destroyInput.value = "1"
    }

    wrapper.classList.add("hidden")
  }
}
