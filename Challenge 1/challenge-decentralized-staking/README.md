# Challenge 1: Decentralized Staking App

Ứng dụng staking ETH sử dụng pattern State Machine để quản lý lifecycle của staking.

## 📋 Tổng quan

Dự án này triển khai một hệ thống staking phi tập trung cho phép người dùng stake ETH và nhận phần thưởng. Hệ thống sử dụng State Machine pattern để quản lý các trạng thái khác nhau của quá trình staking một cách an toàn và có cấu trúc.

## 🎯 Tính năng chính

- ✅ Stake ETH vào pool
- ✅ Unstake và rút ETH
- ✅ Quản lý state machine cho staking lifecycle
- ✅ Frontend với Next.js và wagmi
- ✅ Tích hợp với MetaMask và các ví khác

## 🏗️ Kiến trúc

### State Machine Pattern

State machine quản lý các trạng thái:
- **NotStaked**: Người dùng chưa stake
- **Staking**: Đang trong quá trình stake
- **Staked**: Đã stake thành công
- **Unstaking**: Đang trong quá trình unstake

## 🚀 Cài đặt & Chạy

### Yêu cầu

- Node.js v18+
- Yarn v3.2.3+
- Git

### Các bước

1. **Cài đặt dependencies:**
```bash
yarn install
```

2. **Chạy local blockchain (Hardhat):**
```bash
yarn chain
```

3. **Deploy contracts (terminal mới):**
```bash
yarn deploy
```

4. **Chạy frontend (terminal mới):**
```bash
yarn start
```

5. **Mở trình duyệt:**
Truy cập http://localhost:3000

## 📁 Cấu trúc dự án

```
challenge-decentralized-staking/
├── packages/
│   ├── hardhat/              # Smart contracts
│   │   ├── contracts/        # Solidity contracts
│   │   ├── deploy/           # Deployment scripts
│   │   ├── test/             # Tests
│   │   └── hardhat.config.ts
│   └── nextjs/               # Frontend
│       ├── app/              # Next.js pages
│       ├── components/       # React components
│       └── hooks/            # Custom hooks
└── README.md
```

## 🔧 Cấu hình

### Environment Variables

Tạo file `packages/hardhat/.env`:

```env
PRIVATE_KEY=your_private_key_here
ETHERSCAN_API_KEY=your_etherscan_api_key
ALCHEMY_API_KEY=your_alchemy_api_key
```

## 🧪 Testing

Chạy tests:

```bash
cd packages/hardhat
yarn test
```

## 🌐 Deploy lên Testnet

1. **Cấu hình network trong `hardhat.config.ts`**

2. **Deploy:**
```bash
yarn deploy --network sepolia
```

3. **Verify contracts:**
```bash
yarn verify --network sepolia
```

## 📖 Sử dụng

1. Kết nối ví (MetaMask, WalletConnect, etc.)
2. Chuyển sang network phù hợp (localhost, Sepolia, etc.)
3. Stake ETH bằng cách nhập số lượng và click "Stake"
4. Theo dõi trạng thái staking trên UI
5. Unstake khi muốn rút ETH

## 🔒 Bảo mật

- State machine pattern đảm bảo chuyển đổi trạng thái an toàn
- Access control cho các functions quan trọng
- Reentrancy protection
- Input validation

## 📝 Notes

- Đây là dự án giáo dục, không nên sử dụng trực tiếp trong production
- Luôn test kỹ trên testnet trước khi deploy mainnet

## 📚 Tài liệu tham khảo

- [SpeedRunEthereum](https://speedrunethereum.com/)
- [State Machine Pattern](https://docs.soliditylang.org/)
- [scaffold-eth-2 Documentation](https://docs.scaffoldeth.io/)

## 👤 Tác giả

Phạm Tài Phúc - SpeedRunEthereum

