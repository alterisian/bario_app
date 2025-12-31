import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  // Expects data-map-link-lat and data-map-link-lng on the element
  center(event) {
    const lat = this.element.dataset.mapLinkLat
    const lng = this.element.dataset.mapLinkLng
    // Dispatch a window event the map controller listens for
    window.dispatchEvent(new CustomEvent('center-map', { detail: { lat: lat, lng: lng, zoom: 16 } }))
    // allow the normal turbo navigation to proceed
  }

  fit(event) {
    // Dispatch a fit-map event so the map controller can fit bounds
    window.dispatchEvent(new CustomEvent('fit-map'))
    // allow navigation to proceed
  }
}
