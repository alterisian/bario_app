Next session todo list for agents

Purpose: Short, actionable checklist agents can pick up quickly.

1. Start dev server & smoke-test
   - Start Rails server: `rails s` and open http://localhost:3000
   - Verify Hotwire/Turbo frames work, Mapbox map loads, clicking a stop shows the frame partial and the map recenters.
   - Note any runtime errors in logs and update the issue tracker.

2. Style services list
   - Edit `app/assets/stylesheets/stops.css`
   - Add styles for `.services-list`, `.service-item`, `.service-time`, `.service-name`, `.service-line`.
   - Ensure responsive layout keeps map at 2/3 width on desktop and stacks on mobile.

3. Decide VCR cassette policy
   - Decide whether to commit `spec/fixtures/vcr_cassettes/ctan_services_619.yml`.
   - If committing: add a sentence in `README.md` explaining why the cassette is included and how to re-record.
   - If not: add to `.gitignore` and document how to generate cassettes.

4. Add partial rendering integration spec
   - Create `spec/views/stops/_stop.html.erb_spec.rb` or `spec/components/` test that renders the partial with stubbed `get_next_services` returning multiple services.
   - Assert presence of multiple `.service-item` entries and key fields.

5. Improve error/result handling
   - Replace the `'Error'` string in `Stop#get_next_services` with a small value object or `OpenStruct` carrying `error: true` and `message` (optional).
   - Update tests accordingly.

6. Add CTAN healthcheck task
   - Add `lib/tasks/ctan.rake` with a simple task that calls `Stop.first.fetch_services` and logs status.
   - Consider scheduling later with a background job or supervisor.

7. Run full test suite & CI prep
   - Run `bundle exec rspec` and ensure passing locally.
   - Add a basic GitHub Actions workflow to run `bundle install` and `bundle exec rspec` on push.

Notes
- Keep changes small and well-tested; run focused specs while iterating.
- Prefer non-destructive edits: add new helpers/files rather than large rewrites.

If you want, I can implement items 2, 4, or 6 now before the session ends.
