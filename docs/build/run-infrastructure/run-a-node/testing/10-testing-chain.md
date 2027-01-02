# Testing the chain

Run the tests of the node in the [`verana-node` folder you built from](../12-prerequisites.md#1-build-the-binary). You need Go 1.26.8, `make` and `gcc`.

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
