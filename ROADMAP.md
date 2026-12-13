# Artcism roadmap

Integrate Artcism into the [official Exercism Arturo test runner](https://github.com/exercism/arturo-test-runner). Artcism will execute tests through Unitt and write the Exercism report. The official runner will handle the container, command line entry point, and deployment.

## Available in Artcism

- [x] Run on Arturo 0.11 or later with Unitt `4.0.0-rc.2` from the package registry.
- [x] Generate version 3 `results.json` from Unitt’s report, including test output and task associations.
- [x] Accept the exercise slug, solution directory, and output directory through [`bin/run.sh`](bin/run.sh). Run tests in a temporary copy of the solution and enable skipped tests with Unitt’s `.unskip` option.

## Prepare the upstream integration

- [ ] Publish an Artcism release that the official runner can pin.
- [ ] Inventory the Unitt imports and test APIs used by the official runner fixtures and the [Arturo track](https://github.com/exercism/arturo). Coordinate any changes the track needs for Unitt v4.
- [ ] Adapt the official runner’s `bin/run.sh` to call Artcism. Preserve the three positional arguments and write `results.json` to the supplied output directory. Check how startup failures are reported.
- [ ] Update the golden fixtures for version 3 and compare parsed JSON so whitespace changes do not affect the results.

## Integrate the Docker image

Adopting the official Arturo image depends on [Arturo Docker PR #6](https://github.com/arturo-lang/docker/pull/6) merging and its image being published. Follow progress in [Artcism issue #8](https://github.com/RickBarretto/artcism/issues/8).

- [ ] Pin the published Arturo image and install the pinned Artcism and Unitt releases at image build time.
- [ ] Run the golden fixtures and representative track exercises with networking disabled, a read-only container filesystem, and writable temporary and output mounts. Cover passing, failing, skipped, empty, and errored tests, plus debug output and task associations.
- [ ] Remove the Python parser, Perl skip rewriting, and GUI dependency stubs once the container passes the migrated fixtures.
- [ ] Submit the migration to the official runner repository with the fixture and container results.
