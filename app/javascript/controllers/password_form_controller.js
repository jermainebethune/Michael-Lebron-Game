import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["password", "confirmation", "submit"]

  validate() {
    const password = this.passwordTarget.value
    const confirmation = this.confirmationTarget.value

    const lengthOk = password.length >= 12
    const notCommon = !this.isCommonPassword(password)
    const notUsername = password.toLowerCase() !== (document.querySelector("[data-username]")?.dataset.username || "").toLowerCase()
    const matching = password.length > 0 && password === confirmation

    this.updateRule("length", lengthOk)
    this.updateRule("not-common", password.length > 0 ? notCommon : false)
    this.updateRule("not-username", password.length > 0 ? notUsername : false)
    this.updateRule("match", matching)

    this.submitTarget.disabled = !(lengthOk && notCommon && notUsername && matching)
  }

  updateRule(rule, passed) {
    const ruleEl = document.querySelector(`[data-rule="${rule}"]`)
    if (!ruleEl) return

    const icon = ruleEl.querySelector("[data-password-strength-target='icon']")
    if (passed) {
      icon.innerHTML = "&#x2713;"
      icon.className = "w-5 h-5 rounded-full bg-green-500 text-white flex items-center justify-center text-xs font-bold"
      ruleEl.classList.add("text-green-400")
      ruleEl.classList.remove("text-gray-300")
    } else {
      icon.innerHTML = "&#x2022;"
      icon.className = "w-5 h-5 rounded-full border border-gray-500 flex items-center justify-center text-xs"
      ruleEl.classList.remove("text-green-400")
      ruleEl.classList.add("text-gray-300")
    }
  }

  isCommonPassword(password) {
    const common = [
      "password", "123456", "123456789", "qwerty", "abc123", "monkey", "master",
      "dragon", "111111", "baseball", "iloveyou", "trustno1", "sunshine", "princess",
      "football", "shadow", "superman", "letmein", "welcome", "password1", "password123"
    ]
    return common.includes(password.toLowerCase())
  }
}
