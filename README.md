# kHYPE Rate Provider

Balancer-compatible `IRateProvider` for **kHYPE → HYPE** on HyperEVM.

Mirrors [RocketBalancerRETHRateProvider](https://etherscan.io/address/0x1a8f81c256aee9c640e14bb0453ce247ea0dfe6f): `getRate()` returns the HYPE value of 1 kHYPE via Kinetiq `StakingAccountant.kHYPEToHYPE(1 ether)`.

## Contracts

| Contract | Address |
| --- | --- |
| Staking Accountant (proxy) | [`0x9209648Ec9D448EF57116B73A2f081835643dc7A`](https://hyperevmscan.io/address/0x9209648Ec9D448EF57116B73A2f081835643dc7A) |
| KHYPERateProvider | [`0xE9ddE3708F0c8C4d80D5697aa6631EfC88593397`](https://hyperevmscan.io/address/0xE9ddE3708F0c8C4d80D5697aa6631EfC88593397#code) |

## Usage

```bash
forge build
forge test --fork-url https://rpc.hyperliquid.xyz/evm -vv

# Deploy (reads PRIVATE_KEY from .env)
forge script script/DeployKHYPERateProvider.s.sol \
  --rpc-url hyperevm \
  --broadcast
```

### Verify on HyperEVMScan

Foundry's built-in `--chain 999` mapping is wrong for HyperEVM, so verify via Etherscan API V2 (`chainid=999`) with standard JSON input from:

```bash
forge verify-contract \
  <ADDRESS> \
  src/KHYPERateProvider.sol:KHYPERateProvider \
  --compiler-version v0.8.26+commit.8a97fa7a \
  --num-of-optimizations 200 \
  --evm-version cancun \
  --constructor-args $(cast abi-encode "constructor(address)" 0x9209648Ec9D448EF57116B73A2f081835643dc7A) \
  --show-standard-json-input
```

Post that JSON to `https://api.etherscan.io/v2/api?chainid=999` with `action=verifysourcecode`.
