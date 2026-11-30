# promise_key_registry

## Tests and coverage

- `bin/rails test` measures coverage (SimpleCov, report in `coverage/index.html`).
  With `CI` set it fails below **100% line coverage** (`CI=1 bin/rails test`); without
  it a single test file still passes locally. New code needs tests; unreachable code
  gets removed rather than excluded.
- Coverage starts in `config/boot.rb` (for `rails test`) via `test/start_coverage.rb`,
  and in `test_helper` for other runners, so it is running before the app loads.
  SimpleCov's fork handling is off: it would restart Coverage in each parallel worker
  and drop every file loaded before the fork. Each worker writes its own named result
  instead (`parallelize_setup`/`parallelize_teardown` in `test_helper`).
- Partial runs merge into the previous result set for 10 min. `rm -rf coverage`
  before trusting a number.
- The key pair `show` action sleeps 5 s (and a test asserts it), so the
  suite takes at least that long.
