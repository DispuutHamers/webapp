import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr"

// Date/time picker. Options come from data-flatpickr-* attributes, e.g.
// data-flatpickr-date-format="d-m-Y H:i" data-flatpickr-enable-time="true"
export default class extends Controller {
  connect() {
    const options = {}
    for (const [key, value] of Object.entries(this.element.dataset)) {
      if (!key.startsWith("flatpickr") || key === "flatpickr") continue
      const option = key.charAt(9).toLowerCase() + key.slice(10)
      options[option] = value === "true" ? true : value === "false" ? false : value
    }
    this.picker = flatpickr(this.element, options)
  }

  disconnect() {
    this.picker?.destroy()
  }
}
