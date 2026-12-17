import { Controller } from "@hotwired/stimulus"

// Saves a draft of the form in the background while typing.
export default class extends Controller {
  static targets = ["form", "status"]
  static values = { duration: { type: Number, default: 1000 } }

  save() {
    clearTimeout(this.timeout)

    this.timeout = setTimeout(async () => {
      this.setStatus("Saving...")
      try {
        const response = await fetch(this.formTarget.action, {
          method: "POST",
          body: new FormData(this.formTarget),
          headers: { Accept: "text/javascript" }
        })
        this.setStatus(response.ok ? "Saved!" : "Unable to save!", true)
      } catch {
        this.setStatus("Unable to save!", true)
      }
    }, this.durationValue)
  }

  setStatus(message, clear = false) {
    if (!this.hasStatusTarget) return

    this.statusTarget.textContent = message
    if (clear) setTimeout(() => { this.statusTarget.textContent = "" }, 2000)
  }

  disconnect() {
    clearTimeout(this.timeout)
  }
}
