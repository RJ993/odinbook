import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="text-input"
export default class extends Controller {
  static targets = [ "form" ]
  connect(){
    this.formTarget.reset()
  }
}
