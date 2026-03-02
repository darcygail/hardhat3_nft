# NFT 项目

这是一个基于 Hardhat 的 NFT 智能合约项目，包含两种不同类型的 NFT 实现。

## 项目概述

本项目实现了两个 NFT 合约：

1. **BasicNFT** - 基础 NFT 合约，所有代币共享同一个 IPFS 元数据
2. **RandomIpfsNFT** - 随机 IPFS NFT 合约，支持付费铸造和随机品种选择

## 合约说明

### BasicNFT

[`BasicNFT.sol`](contracts/BasicNFT.sol) 是一个简单的 ERC721 NFT 合约：

- 合约名称：BasicNFT (BNFT)
- 特点：所有 NFT 共享同一个 IPFS URI
- 功能：
  - `mint(address to)` - 铸造新的 NFT

### RandomIpfsNFT

[`RandomIpfsNFT.sol`](contracts/RandomIpfsNFT.sol) 是一个更复杂的 NFT 合约，具有以下特性：

- 合约名称：RandomIpfsNFT (RINFT)
- 支持三种狗狗品种：PUG（哈巴狗）、SHIBA_INU（柴犬）、ST_BERNARD（圣伯纳犬）
- 稀有度机制：
  - PUG: 10% 概率
  - SHIBA_INU: 30% 概率
  - ST_BERNARD: 60% 概率

#### 主要功能

- `requestNFT(address to)` - 付费铸造随机品种的 NFT
- `withdraw()` - 合约所有者提取铸造费用
- `getMintFee()` - 查询铸造费用
- `getDogTokenUris()` - 获取所有狗狗图片 URI
- `getTokenId()` - 获取当前 tokenId

## 项目结构

```
contracts/          # 智能合约源代码
├── BasicNFT.sol
└── RandomIpfsNFT.sol

scripts/            # 部署和交互脚本
├── mint-basic-nft.ts
├── mint-random-ipfs-nft.ts
└── list-ntf-owner.ts

ignition/modules/   # Hardhat Ignition 部署模块
└── RandomIpfsNFT.ts

test/               # 测试文件
artifacts/          # 编译产物
cache/              # 缓存文件
```

## 安装依赖

```bash
npm install
```

## 编译合约

```bash
npx hardhat compile
```

## 部署合约

使用 Hardhat Ignition 部署 RandomIpfsNFT：

```bash
npx hardhat ignition deploy ignition/modules/RandomIpfsNFT.ts --network localhost
```

部署参数在 [`ignition/modules/RandomIpfsNFT.ts`](ignition/modules/RandomIpfsNFT.ts) 中配置：

- 铸造费用：0.01 ETH
- 三个狗狗品种的 IPFS URI

## 使用脚本

### 1. 铸造 BasicNFT

运行 [`scripts/mint-basic-nft.ts`](scripts/mint-basic-nft.ts)：

```bash
npx hardhat run scripts/mint-basic-nft.ts --network localhost
```

功能：

- 铸造 BasicNFT 到指定地址
- 显示 Token URI

### 2. 铸造 RandomIpfsNFT

运行 [`scripts/mint-random-ipfs-nft.ts`](scripts/mint-random-ipfs-nft.ts)：

```bash
npx hardhat run scripts/mint-random-ipfs-nft.ts --network localhost
```

功能：

- 查询并支付铸造费用
- 随机铸造一个狗狗 NFT
- 显示代币持有者余额

### 3. 查询 NFT 铸造记录

运行 [`scripts/list-ntf-owner.ts`](scripts/list-ntf-owner.ts)：

```bash
npx hardhat run scripts/list-ntf-owner.ts --network localhost
```

功能：

- 监听 `NftMinted` 事件
- 显示所有铸造的 NFT 信息（tokenId、铸造者、URI）

## 配置说明

### 合约地址

在脚本中需要替换为实际部署的合约地址：

- BasicNFT: 在 [`scripts/mint-basic-nft.ts`](scripts/mint-basic-nft.ts) 中更新
- RandomIpfsNFT: 在 [`scripts/mint-random-ipfs-nft.ts`](scripts/mint-random-ipfs-nft.ts) 和 [`scripts/list-ntf-owner.ts`](scripts/list-ntf-owner.ts) 中更新

### Hardhat 配置

配置文件：[`hardhat.config.ts`](hardhat.config.ts)

## 技术栈

- Solidity ^0.8.24
- Hardhat
- OpenZeppelin Contracts (ERC721, Ownable)
- Viem (以太坊交互)
- TypeScript

## 注意事项

⚠️ **重要提示**：[`RandomIpfsNFT.sol`](contracts/RandomIpfsNFT.sol) 中的 [`_getRandomNumber()`](contracts/RandomIpfsNFT.sol) 函数使用伪随机数生成，**不适合生产环境使用**。生产环境应使用 Chainlink VRF 等可验证随机数服务。

## 许可证

MIT
