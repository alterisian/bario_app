paradas = {"paradas":[{"idParada":"619","idNucleo":"1","idZona":"A","nombre":"Alaska","latitud":"36.70216944444445","longitud":"-4.442536111111111","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"},{"idParada":"1543","idNucleo":"1","idZona":"A","nombre":"Barbarela (Metro)","latitud":"36.711682","longitud":"-4.445876","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"},{"idParada":"1049","idNucleo":"1","idZona":"A","nombre":"Barriada Del Carmen","latitud":"36.71088888888889","longitud":"-4.448075","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"},{"idParada":"495","idNucleo":"1","idZona":"A","nombre":"C\u00e1rcel","latitud":"36.71147222222223","longitud":"-4.444866666666667","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"},{"idParada":"1047","idNucleo":"1","idZona":"A","nombre":"Cruz De Humilladero","latitud":"36.712022222222224","longitud":"-4.441800000000001","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"},{"idParada":"617","idNucleo":"1","idZona":"A","nombre":"Goya","latitud":"36.70573055555556","longitud":"-4.4379583333333334","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"},{"idParada":"615","idNucleo":"1","idZona":"A","nombre":"Isla","latitud":"36.70741666666667","longitud":"-4.435791666666667","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"},{"idParada":"1551","idNucleo":"1","idZona":"A","nombre":"La Isla (Metro)","latitud":"36.707963","longitud":"-4.435499","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"},{"idParada":"1544","idNucleo":"1","idZona":"A","nombre":"La Uni\u00f3n (Metro)","latitud":"36.711153","longitud":"-4.440349","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"},{"idParada":"1550","idNucleo":"1","idZona":"A","nombre":"Princesa (Metro)","latitud":"36.704348","longitud":"-4.440256","idMunicipio":"1","municipio":"M\u00e1laga","nucleo":"M\u00e1laga"}]}

# Process and output stop details
# 2403 parada for the 20 bus. Ok, these are just malaga bus stops, not andalucia serviced. see: https://navega.emtmalaga.es/parada?codPar=1517
# 1517 parada for the 15 bus.

stops = paradas["paradas"] || paradas[:paradas]
get = ->(h, k) { h[k.to_s] || h[k.to_sym] }

stops.each do |s|
  id = get.call(s, "idParada")
  name = get.call(s, "nombre")
  lat = get.call(s, "latitud")
  lon = get.call(s, "longitud")
  municipio = get.call(s, "municipio")
  # puts "ID: #{id} | Name: #{name} | Lat: #{lat} | Lon: #{lon} | Municipio: #{municipio}"

  lat_s = sprintf("%.3g", lat.to_f)
  lon_s = sprintf("%.3g", lon.to_f)

  puts " Name: #{name} (ID: #{id}) | Lat: #{lat_s} | Lon: #{lon_s} "
end

# Create or update Stop records in the database
puts "Importing stops into DB..."
stops ||= []
require_relative '../config/environment' unless defined?(Rails)

ActiveRecord::Base.transaction do
  stops.each do |s|
    id = get.call(s, 'idParada')
    next unless id

    stop = Stop.find_or_initialize_by(id_parada: id.to_s)
    stop.id_nucleo = (get.call(s, 'idNucleo') || 0).to_i
    stop.id_zona = get.call(s, 'idZona')
    stop.nombre = get.call(s, 'nombre')
    stop.latitud = (get.call(s, 'latitud') || 0).to_f
    stop.longitud = (get.call(s, 'longitud') || 0).to_f
    stop.id_municipio = (get.call(s, 'idMunicipio') || 0).to_i
    stop.municipio = get.call(s, 'municipio')
    stop.nucleo = get.call(s, 'nucleo')
    stop.save!
  end
end

puts "Import complete. Stop count: #{Stop.count}"