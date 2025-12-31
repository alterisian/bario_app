import { Controller } from "@hotwired/stimulus"
//= require mapbox-gl

export default class extends Controller {
  static values = { stops: Array }

  connect() {
    // Mapbox token must be provided via a meta tag in the layout: <meta name="mapbox-token" content="...">
    const tokenMeta = document.querySelector('meta[name="mapbox-token"]')
    const token = tokenMeta ? tokenMeta.content : null
    if (!token) {
      this.element.innerHTML = '<div style="color: red;">Mapbox token missing. Set MAPBOX_TOKEN in ENV and add meta tag.</div>'
      return
    }

    // Dynamically load Mapbox GL JS from CDN
    const link = document.createElement('link')
    link.href = 'https://api.mapbox.com/mapbox-gl-js/v2.15.0/mapbox-gl.css'
    link.rel = 'stylesheet'
    document.head.appendChild(link)

    const script = document.createElement('script')
    script.src = 'https://api.mapbox.com/mapbox-gl-js/v2.15.0/mapbox-gl.js'
    script.onload = () => this.initMap(token)
    document.head.appendChild(script)

    // Listen for map control events from other UI elements
    this._centerHandler = (e) => {
      const d = e.detail || {}
      if (!this.map) return
      const lng = parseFloat(d.lng || d.lon || d.longitude)
      const lat = parseFloat(d.lat || d.latitude)
      const zoom = d.zoom ? parseFloat(d.zoom) : undefined
      if (!isNaN(lat) && !isNaN(lng)) {
        if (typeof zoom === 'number') {
          this.map.flyTo({ center: [lng, lat], zoom: zoom })
        } else {
          this.map.flyTo({ center: [lng, lat] })
        }
      }
    }

    this._fitHandler = (/*e*/) => {
      if (!this.map || !this._bounds) return
      try {
        this.map.fitBounds(this._bounds, { padding: 40 })
      } catch (err) {
        // ignore
      }
    }

    window.addEventListener('center-map', this._centerHandler)
    window.addEventListener('fit-map', this._fitHandler)
  }

  initMap(token) {
    // eslint-disable-next-line no-undef
    mapboxgl.accessToken = token
    // eslint-disable-next-line no-undef
    const map = new mapboxgl.Map({
      container: this.element.id,
      style: 'mapbox://styles/mapbox/streets-v11',
      // Center on provided coords (lon, lat)
      center: [-4.444020585026937, 36.708748489549194],
      // Zoom increased by ~2 levels (previous default 12 -> now 14)
      zoom: 14
    })

    this._bounds = new mapboxgl.LngLatBounds()
    this.markers = []

    this.stopsValue.forEach(s => {
      if (!s.latitud || !s.longitud) return
      const el = document.createElement('div')
      el.className = 'marker'
      // eslint-disable-next-line no-undef
      const marker = new mapboxgl.Marker(el)
        .setLngLat([s.longitud, s.latitud])
        .setPopup(new mapboxgl.Popup({ offset: 25 }).setText(`${s.nombre} (${s.id_parada})`))
        .addTo(map)
      this.markers.push(marker)
      this._bounds.extend([s.longitud, s.latitud])
    })

    // If there are markers, fit bounds initially
    if (this.markers && this.markers.length > 0) {
      try {
        map.fitBounds(this._bounds, { padding: 40 })
      } catch (err) {
        // ignore
      }
    }

    this.map = map
  }

  disconnect() {
    window.removeEventListener('center-map', this._centerHandler)
    window.removeEventListener('fit-map', this._fitHandler)
  }
}
