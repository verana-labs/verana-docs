# Testing the Chain

Run the tests of the node in a clone of [verana-node](https://github.com/verana-labs/verana-node). You need Go 1.26.8, `make` and `gcc`.

Run the unit tests:

```bash
make test
```

Run the tests with coverage:

```bash
make test-coverage
```

The report is written to `coverage.html`. Open it in a browser.

For end-to-end journeys against a running chain, see the [test harness](./30-test-harness.md).
