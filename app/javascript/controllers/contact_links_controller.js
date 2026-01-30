import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["list", "template", "addButton"]

  add(event) {
    const platform = event.params.platform
    if (!platform) return

    if (this.listTarget.querySelector(`[data-platform='${platform}']`)) {
      return
    }

    const content = this.templateTarget.innerHTML
      .replace(/NEW_RECORD/g, Date.now())
      .replace(/__PLATFORM__/g, platform)

    this.listTarget.insertAdjacentHTML("beforeend", content)
  }

  remove(event) {
    const wrapper = event.target.closest("[data-contact-field]")
    if (!wrapper) return

    const destroyInput = wrapper.querySelector("input[data-destroy-field]")
    if (destroyInput) {
      destroyInput.value = "1"
    }

    wrapper.classList.add("hidden")
  }
}
