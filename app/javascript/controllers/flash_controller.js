import { Controller } from '@hotwired/stimulus'

export default class FlashController extends Controller {
  connect () {
    setTimeout(() => {
      this.dismiss()
    }, 5000)
  }

  dismiss () {
    this.element.remove()
  }
}
