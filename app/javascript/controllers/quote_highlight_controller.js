import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.element.classList.add("pulse")
    setTimeout(() => this.element.classList.remove("pulse"), 3000)
  }
}
