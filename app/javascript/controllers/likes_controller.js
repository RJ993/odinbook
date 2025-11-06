import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="likes"
export default class extends Controller {
  static values = { count: {type: Number, default: 0}, existence: {type: Boolean, default: false}}
  static targets = [ "likeButton", "likedButton", "counter" ]
  static classes = [ "hide" ]
  connect(){
    if (this.existenceValue == true){
    this.likeButtonTarget.classList.add(this.hideClass)
    this.likedButtonTarget.classList.remove(this.hideClass)
    }
    this.counterTarget.textContent = this.countValue
  }
  addCheck() {
    if (this.existenceValue == false){
    this.countValue++
    this.likeButtonTarget.classList.add(this.hideClass)
    this.likedButtonTarget.classList.remove(this.hideClass)
    this.counterTarget.textContent = this.countValue
    this.existenceValue = true
    }
  }
  removeCheck() {
    if (this.existenceValue == true){
    this.countValue--
    this.likeButtonTarget.classList.remove(this.hideClass)
    this.likedButtonTarget.classList.add(this.hideClass)
    this.counterTarget.textContent = this.countValue
    this.existenceValue = false
    }
  }
}
