![Qevane Lens](assets/banner.svg)

# Qevane Contracts

Experimental Solidity commitment registry for canonical capsule digests.

## Usage

Run `forge test`. Call `register(bytes32 digest)` with the SHA-256 payload digest from Protocol. Each sender can register a digest once. The registry records a commitment and block number, not proof validity, authorship of underlying data, token utility or timestamp accuracy. Not deployed or audited.

## Ecosystem

[Lens](https://github.com/tryqevanedevs/qevane-lens) · [core](https://github.com/tryqevanedevs/Qevane-core) · [protocol](https://github.com/tryqevanedevs/Qevane-protocol) · [verifier](https://github.com/tryqevanedevs/Qevane-verifier) · [indexer](https://github.com/tryqevanedevs/Qevane-indexer) · [sdk](https://github.com/tryqevanedevs/Qevane-sdk) · [archive](https://github.com/tryqevanedevs/Qevane-archive) · [contracts](https://github.com/tryqevanedevs/Qevane-contracts) · [docs](https://github.com/tryqevanedevs/Qevane-docs)

Development baseline; no deployed network, partnerships, or production verification is implied.

Official project domain: [qevane.com](https://qevane.com).

[Developer portal source](https://github.com/tryqevanedevs/Qevane-docs) · Intended hostname: `docs.qevane.com` (activation pending).
