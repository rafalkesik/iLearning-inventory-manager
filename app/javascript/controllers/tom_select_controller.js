import { Controller } from "@hotwired/stimulus"
import TomSelect from "tom-select"

export default class extends Controller {
  connect() {
    this.tomSelect = new TomSelect(this.element, {
      plugins: ["remove_button"],
      placeholder: "Choose tags...",
      create: true,
      allowEmptyOption: false
    })
  }

  disconnect() {
    this.tomSelect?.destroy()
  }
}