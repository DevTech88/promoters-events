import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    timeout: { type: Number, default: 5000 } // auto-hide after 5s by default
  }

  connect() {
    // Automatically hide flash after timeout (if > 0)
    if (this.timeoutValue > 0) {
      this.timeout = setTimeout(() => this.dismiss(), this.timeoutValue)
    }
  }

  dismiss() {
    this.element.classList.add("opacity-0", "transition", "duration-300")
    // Wait for animation before removing element
    setTimeout(() => this.element.remove(), 300)
  }

  disconnect() {
    clearTimeout(this.timeout)
  }
}
