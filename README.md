# Clovis Token Contracts

Clovis Token is an ERC20 token contract based on OpenZeppelin with the following features:

## Contract Features

- **ERC20 Standard**: Fully compliant with ERC20 standard token
- **Burnable**: Token holders can burn their own tokens
- **Ownable**: Contract owner can mint new tokens
- **Permit**: Supports EIP-2612 permit functionality, allowing gasless approvals
- **Custom Decimals**: Decimals can be set during deployment

## Technical Specifications

- **Solidity Version**: ^0.8.29
- **Based on**: OpenZeppelin Contracts v5.x
- **Testing Framework**: Foundry
- **Default Configuration**:
  - Name: "Yei Finance""
  - Symbol: "CLO"
  - Decimals: 18
  - Initial Supply: 1,000,000,000 tokens

## Foundry Toolkit

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

### Deploy

Deploy the Clovis token contract:

```shell
$ forge script script/Clovis.s.sol:ClovisScript --rpc-url <your_rpc_url> --private-key <your_private_key> --broadcast --verify
```

Local deployment testing (using Anvil):

```shell
# Start local node
$ anvil

# Deploy contract in another terminal
$ forge script script/Clovis.s.sol:ClovisScript --rpc-url http://localhost:8545 --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --broadcast
```

### Contract Interaction

View token information:

```shell
# View token name
$ cast call <contract_address> "name()" --rpc-url <rpc_url>

# View token symbol
$ cast call <contract_address> "symbol()" --rpc-url <rpc_url>

# View total supply
$ cast call <contract_address> "totalSupply()" --rpc-url <rpc_url>

# View account balance
$ cast call <contract_address> "balanceOf(address)" <account_address> --rpc-url <rpc_url>
```

Execute transactions (requires private key):

```shell
# Transfer tokens
$ cast send <contract_address> "transfer(address,uint256)" <to_address> <amount> --private-key <private_key> --rpc-url <rpc_url>

# Mint tokens (owner only)
$ cast send <contract_address> "mint(address,uint256)" <to_address> <amount> --private-key <private_key> --rpc-url <rpc_url>

# Burn tokens
$ cast send <contract_address> "burn(uint256)" <amount> --private-key <private_key> --rpc-url <rpc_url>
```
