import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["username", "questionSection", "questionText", "answer"]

  async submit(event) {
    // Only intercept if the question section is hidden (first step: look up username)
    if (this.questionSectionTarget.classList.contains("hidden")) {
      event.preventDefault()

      const username = this.usernameTarget.value.trim()
      if (!username) return

      // Fetch security question via a simple GET with username param
      const response = await fetch(`/forgot_password/lookup?username=${encodeURIComponent(username)}`)
      const data = await response.json()

      if (data.question) {
        this.questionTextTarget.textContent = data.question
        this.questionSectionTarget.classList.remove("hidden")
        this.answerTarget.focus()
      } else {
        // No question found - let the form submit normally to show server-side error
        this.element.submit()
      }
    }
    // If question section is visible, let the form submit normally
  }
}
