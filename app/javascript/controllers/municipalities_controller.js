import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["state", "municipality"]
  static values = { data: Object, selected: String }

  connect() {
    this.updateMunicipalities()
  }

  updateMunicipalities() {
    if (!this.hasStateTarget || !this.hasMunicipalityTarget) return

    const state = this.stateTarget.value
    const municipalities = this.dataValue[state] || []

    this.municipalityTarget.innerHTML = ""

    const placeholder = document.createElement("option")
    placeholder.value = ""
    placeholder.textContent = state ? "Selecione" : "Selecione um estado"
    this.municipalityTarget.appendChild(placeholder)

    municipalities.forEach((name) => {
      const option = document.createElement("option")
      option.value = name
      option.textContent = name
      this.municipalityTarget.appendChild(option)
    })

    if (this.selectedValue) {
      this.municipalityTarget.value = this.selectedValue
    }
  }
}
