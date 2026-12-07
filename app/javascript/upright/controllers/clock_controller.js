import { Controller } from "@hotwired/stimulus"

// Shows a <time>'s clock in the app's zone, written 12- or 24-hour the way the
// visitor's browser writes times, so it reads like the datetime inputs beside it.
export default class extends Controller {
  static values = { timeZone: String }

  connect() {
    const time = new Date(this.element.getAttribute("datetime"))
    const format = new Intl.DateTimeFormat(undefined, { hour: "numeric", minute: "2-digit", timeZone: this.timeZoneValue })

    this.element.textContent = format.format(time)
  }
}
