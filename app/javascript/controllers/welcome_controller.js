import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["message"]

  connect() {
    console.log("Welcome controller connected!")
    this.showMessage()
  }

  showMessage() {
    if (this.hasMessageTarget) {
      this.messageTarget.classList.add("fade-in")
      console.log("Welcome message displayed")
    }
  }

  greet(event) {
    const name = event.target.value || "Guest"
    alert(`Hello, ${name}! Welcome to Post App.`)
  }
}
