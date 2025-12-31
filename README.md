# Barrio App

This Rails app lists Malaga bus stops and fetches next services from the CTAN (Andalucía) API.

## API interactions (CTAN / Andalucía)

- Endpoint:

	`http://api.ctan.es/v1/Consorcios/{region}/paradas/{stop_id}/servicios?horaIni={horaIni}`

	- `region`: 4 (Málaga)
	- `stop_id`: `Stop#id_parada`
	- `horaIni`: formatted as `dd-mm-YYYY+HH:MM` (helper available)

- Key methods:
	- `ApplicationHelper#datetime_to_andalucia_format(time = Time.now)` — formats time for the API.
	- `Stop#services_url(region = 4)` — builds CTAN URL for a stop.
	- `Stop#fetch_services(region = 4)` — calls the API via Faraday, parses JSON, normalizes `servicios` -> `services`.
	- `Stop#get_next_services(region = 4)` — helper for views. Returns a simple HTML-safe string or `No services found` / `Error`.

## Tests covering API interactions

- Unit tests:
	- `spec/models/fetch_services_spec.rb` — success, non-200, timeout, invalid JSON.
	- `spec/models/get_next_services_spec.rb` — displays services, no services, and error behavior.

- Integration & VCR:
	- `spec/integration/ctan_services_spec.rb` and `spec/integration/ctan_services_format_spec.rb` — record a real CTAN response for `id_parada: 619` and assert structure.
	- Cassette: `spec/fixtures/vcr_cassettes/ctan_services_619.yml`.

- VCR config: `spec/support/vcr.rb` (records with `:once` by default, uses WebMock).

## VCR usage

- Purpose: record one real CTAN response, then replay it for deterministic tests.
- Cassette directory: `spec/fixtures/vcr_cassettes/`
- Typical workflow:
	1. Record: run the integration spec once (or run the supplied script) to create the cassette with today's `horaIni`.
		 - The project includes a small recorder script `script/record_ctan.rb` that uses the real datetime helper and writes the cassette.
	2. Commit the cassette to the repository (optional, recommended for CI).
	3. Subsequent test runs replay the cassette; no external HTTP calls required.

- VCR config notes:
	- Default record mode used: `:once` (records the first time, replays afterwards).
	- If you need to re-record, delete the cassette and re-run the recorder/spec.

## Hotwire & Frontend

- Turbo:
	- Stops list uses Turbo Frames (`stops-frame`) for in-place show/back navigation.

- Stimulus controllers:
	- `map_controller.js` — initializes Mapbox and listens for `center-map` / `fit-map` events.
	- `map_link_controller.js` — dispatches those events from stop links.

- Mapbox token: set `MAPBOX_TOKEN` in the environment before starting Rails.

## Rails architecture (brief)

- Rails 8 app (SQLite3 default for development).
- MVC:
	- Models: `app/models/stop.rb` (contains API URL + fetch logic + view helper).
	- Views: `app/views/stops/*` (index uses Turbo + Stimulus, partial `_stop.html.erb`, `_frame_show.html.erb`).
	- Controllers: standard scaffolded `StopsController` with Turbo frame-aware responses.
- Frontend: Hotwire (Turbo + Stimulus), Mapbox GL JS used via Stimulus controller.

## How to install / run (Linux)

Prereqs: install a Ruby manager (rbenv or rvm), Node (if using jsbundling), yarn (optional), SQLite.

Example using rbenv:

```bash
# install rbenv (example)
sudo apt update
sudo apt install -y git build-essential libssl-dev libreadline-dev zlib1g-dev

# build & install Ruby (example)
# follow rbenv docs; sample:
git clone https://github.com/rbenv/rbenv.git ~/.rbenv
cd ~/.rbenv && src/configure && make -C src
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init - bash)"' >> ~/.bashrc
source ~/.bashrc
git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
rbenv install 3.4.5
rbenv global 3.4.5

# in project
cd /home/ian/code/barrio/barrio_app
gem install bundler
bundle install
bin/rails db:setup   # creates db, runs migrations, seeds (if applicable)

# start server
MAPBOX_TOKEN="pk.your_token" bin/rails server
# open http://localhost:3000/stops
```

## Running tests

```bash
bundle install
bundle exec rspec
```

## Recording / re-recording the VCR cassette

- Use the recorder script (non-test) to record the live CTAN response with the real timestamp (this was added so tests can be recorded on demand):
```bash
ruby script/record_ctan.rb
```

- Once recorded, tests replay the cassette (no network required).

## Extras

- If you want a periodic healthcheck for the CTAN API, consider a rake task or a small script that calls `Stop#fetch_services` for a set of canonical stops and alerts on failures.

---

If you'd like, I can:

- Add this README to Git and commit it.
- Add a rake task for healthchecks.
- Convert inline CSS to SCSS variables.

## Agent rules
See AGENTIFICATION_RULES.md for agent guidelines.
