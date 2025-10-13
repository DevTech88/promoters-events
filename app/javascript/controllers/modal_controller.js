import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["content"]

  connect() {
    this.element.addEventListener("turbo:frame-load", this.fadeIn.bind(this))
  }

  disconnect() {
    this.element.removeEventListener("turbo:frame-load", this.fadeIn.bind(this))
  }

  open() {
    this.fadeIn()
  }

  close() {
    this.fadeOut()
  }

  fadeIn() {
    this.element.classList.remove("hidden")
    requestAnimationFrame(() => {
      this.element.classList.remove("opacity-0")
    })
  }

  fadeOut() {
    this.element.classList.add("opacity-0")
    setTimeout(() => {
      this.element.classList.add("hidden")
      this.element.innerHTML = ""
    }, 300)
  }
}
