# Clovis Token Contracts

Clovis Token 是一個基於 OpenZeppelin 的 ERC20 代幣合約，具有以下特性：

## 合約特性

- **ERC20 標準**: 完全符合 ERC20 標準的代幣
- **可燃燒 (Burnable)**: 持有者可以銷毀自己的代幣
- **擁有權控制 (Ownable)**: 合約擁有者可以鑄造新代幣
- **許可功能 (Permit)**: 支援 EIP-2612 許可功能，允許無 gas 的批准
- **自定義小數位數**: 可在部署時設定小數位數

## 技術規格

- **Solidity 版本**: ^0.8.20
- **基於**: OpenZeppelin Contracts v5.x
- **測試框架**: Foundry
- **預設配置**:
  - 名稱: "Clovis Token"
  - 符號: "CLOVIS"
  - 小數位數: 18
  - 初始供應量: 1,000,000 代幣

## Foundry 工具鏈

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

首先設定環境變數：

```shell
set -o allexport
source .env
set +o allexport
```

部署 Clovis 代幣合約：

```shell
$ forge script script/Clovis.s.sol:ClovisScript --rpc-url <your_rpc_url> --private-key <your_private_key> --broadcast --verify
```

本地部署測試 (使用 Anvil):

```shell
# 啟動本地節點
$ anvil

# 在另一個終端部署合約
$ forge script script/Clovis.s.sol:ClovisScript --rpc-url http://localhost:8545 --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --broadcast
```

### 合約交互

查看代幣資訊：

```shell
# 查看代幣名稱
$ cast call <contract_address> "name()" --rpc-url <rpc_url>

# 查看代幣符號
$ cast call <contract_address> "symbol()" --rpc-url <rpc_url>

# 查看總供應量
$ cast call <contract_address> "totalSupply()" --rpc-url <rpc_url>

# 查看帳戶餘額
$ cast call <contract_address> "balanceOf(address)" <account_address> --rpc-url <rpc_url>
```

執行交易 (需要私鑰):

```shell
# 轉帳代幣
$ cast send <contract_address> "transfer(address,uint256)" <to_address> <amount> --private-key <private_key> --rpc-url <rpc_url>

# 鑄造代幣 (僅擁有者)
$ cast send <contract_address> "mint(address,uint256)" <to_address> <amount> --private-key <private_key> --rpc-url <rpc_url>

# 燃燒代幣
$ cast send <contract_address> "burn(uint256)" <amount> --private-key <private_key> --rpc-url <rpc_url>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```
