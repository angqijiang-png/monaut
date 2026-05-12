# Contributing

## Development workflow

1. Fork the repository and create a feature branch.
2. Make your changes.
3. Run `forge fmt` to format Solidity code.
4. Run `forge test` to ensure all tests pass.
5. Open a pull request targeting `main`.

## Code standards

- All Solidity must pass `forge fmt --check`.
- All contracts must compile with `forge build`.
- New level factories must extend `LevelFactory`.
