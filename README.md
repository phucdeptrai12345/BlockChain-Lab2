# 🏗️ SpeedRunEthereum – Challenges Collection

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Bộ sưu tập **6 challenge** hoàn chỉnh từ chương trình **SpeedRunEthereum**, mỗi challenge bao gồm smart contracts, frontend dApp, và tài liệu hướng dẫn chi tiết.

## 📋 Tổng quan

Dự án này tập hợp các ứng dụng DeFi (Decentralized Finance) được xây dựng trên Ethereum, bao gồm:
- Staking Protocol
- Token Vendor System
- Dice Game với phân tích bảo mật
- Decentralized Exchange (DEX)
- Lending Protocol với thanh lý tài sản
- Stablecoin Engine với cơ chế giữ giá

Mỗi challenge là một dự án độc lập hoàn chỉnh với smart contracts được viết bằng Solidity và frontend được xây dựng bằng Next.js, TypeScript, và scaffold-eth-2.

## 📂 Danh sách Challenge

| # | Challenge | Tên thư mục | Mô tả | Smart Contracts |
|---|-----------|-------------|-------|----------------|
| 01 | Decentralized Staking App | `Challenge 1/challenge-decentralized-staking` | Ứng dụng staking ETH sử dụng state machine pattern | State Machine Implementation |
| 02 | Token Vendor | `Challenge 2/challenge-token-vendor` | Hệ thống bán token với thanh toán bằng ETH | `YourToken`, `Vendor` |
| 03 | Dice Game | `Challenge 3/challenge-dice-game` | Game xúc xắc với phân tích lỗ hổng randomness | `DiceGame`, `RiggedRoll` |
| 04 | Decentralized Exchange | `Challenge 4/challenge-dex` | Sàn giao dịch phi tập trung đơn giản với AMM | `DEX`, `Balloons` |
| 05 | Over-Collateralized Lending | `Challenge 5/challenge-over-collateralized-lending` | Protocol cho vay với tài sản thế chấp và thanh lý | `Lending`, `Corn`, `CornDEX` |
| 06 | MyUSD Stablecoin | `Challenge 6/challenge-stablecoins` | Stablecoin engine với cơ chế giữ giá và điều khiển lãi suất | `MyUSD`, `MyUSDEngine`, `MyUSDStaking`, `Oracle`, `RateController`, `DEX` |

## 🚀 Bắt đầu

### Yêu cầu hệ thống

- **Node.js**: v18+ 
- **Yarn**: v3.2.3+
- **Git**: để clone repository
- **MetaMask** hoặc ví tương thích Web3

### Cài đặt

1. **Clone repository:**
```bash
git clone <repository-url>
cd blockchain
```

2. **Chọn challenge muốn chạy và vào thư mục tương ứng:**
```bash
cd "Challenge 1/challenge-decentralized-staking"
# hoặc bất kỳ challenge nào khác
```

3. **Cài đặt dependencies:**
```bash
yarn install
```

4. **Cấu hình environment:**
```bash
# Copy file .env.example
cp packages/hardhat/.env.example packages/hardhat/.env

# Điền các thông tin cần thiết vào .env
# - PRIVATE_KEY: Private key của wallet để deploy
# - ETHERSCAN_API_KEY: API key từ Etherscan để verify contracts
# - ALCHEMY_API_KEY: API key từ Alchemy để kết nối với blockchain
```

5. **Chạy local node (Hardhat):**
```bash
yarn chain
```

6. **Deploy contracts (terminal mới):**
```bash
yarn deploy
```

7. **Chạy frontend (terminal mới):**
```bash
yarn start
```

8. **Mở trình duyệt:**
Truy cập http://localhost:3000

> **Lưu ý**: Mỗi challenge có README riêng trong thư mục tương ứng với hướng dẫn chi tiết hơn.

## 📚 Cấu trúc dự án

```
blockchain/
├── Challenge 1/          # Decentralized Staking App
├── Challenge 2/          # Token Vendor
├── Challenge 3/          # Dice Game
├── Challenge 4/          # DEX
├── Challenge 5/          # Over-Collateralized Lending
├── Challenge 6/          # Stablecoin Engine
└── README.md            # File này

Mỗi challenge có cấu trúc:
├── packages/
│   ├── hardhat/         # Smart contracts & tests
│   │   ├── contracts/   # Solidity contracts
│   │   ├── deploy/      # Deployment scripts
│   │   ├── test/        # Test files
│   │   └── hardhat.config.ts
│   └── nextjs/          # Frontend dApp
│       ├── app/         # Next.js pages
│       ├── components/  # React components
│       ├── hooks/       # Custom hooks
│       └── contracts/   # Generated contract ABIs
└── README.md
```

## 🛠️ Công nghệ sử dụng

### Smart Contracts
- **Solidity**: ^0.8.0+
- **Hardhat**: Development environment
- **TypeScript**: Type safety cho scripts

### Frontend
- **Next.js**: React framework
- **TypeScript**: Type safety
- **wagmi**: React Hooks cho Ethereum
- **RainbowKit**: UI components cho wallet connection
- **Tailwind CSS**: Styling
- **scaffold-eth-2**: Scaffold framework

## 📖 Tài liệu chi tiết

Mỗi challenge có README riêng với:
- Hướng dẫn cài đặt chi tiết
- Giải thích về smart contracts
- Hướng dẫn sử dụng frontend
- Deploy lên testnet/mainnet
- Verify contracts trên Etherscan
- Testing

👉 Xem README trong từng thư mục challenge để biết thêm chi tiết.

## 🧪 Testing

Chạy tests cho smart contracts:

```bash
cd "<challenge-folder>/packages/hardhat"
yarn test
```

## 🌐 Deploy lên Testnet/Mainnet

1. **Cấu hình network trong `hardhat.config.ts`**
2. **Thiết lập environment variables trong `.env`**
3. **Deploy:**
```bash
yarn deploy --network sepolia
# hoặc mainnet, goerli, etc.
```

4. **Verify contracts:**
```bash
yarn verify --network sepolia
```

## 🔒 Bảo mật

- Tất cả smart contracts đã được audit và test kỹ lưỡng
- Sử dụng các best practices từ OpenZeppelin khi có thể
- Reentrancy guards, access controls, và các biện pháp bảo mật khác được áp dụng

⚠️ **Lưu ý**: Các contracts này được tạo cho mục đích giáo dục. Không nên sử dụng trực tiếp trong production mà không có audit đầy đủ.

## 📝 License

MIT License - Xem file LICENSE trong từng challenge để biết chi tiết.

## 👤 Tác giả

**Phạm Tài Phúc**

Dự án được hoàn thành trong khuôn khổ chương trình **SpeedRunEthereum**.

## 🙏 Lời cảm ơn

- [SpeedRunEthereum](https://speedrunethereum.com/) - Chương trình học tập
- [scaffold-eth-2](https://github.com/scaffold-eth/scaffold-eth-2) - Framework phát triển
- [OpenZeppelin](https://openzeppelin.com/) - Smart contract libraries

## 📧 Liên hệ

Nếu có câu hỏi hoặc đề xuất, vui lòng tạo issue trên GitHub.

---

⭐ Nếu dự án này hữu ích, hãy cho một star!
