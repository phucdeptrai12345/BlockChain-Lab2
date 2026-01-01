# Hướng Dẫn Chạy Dự Án Over-Collateralized Lending

## Yêu Cầu

- Node.js v18 LTS
- Yarn v1 hoặc v2+
- Git

## Cài Đặt

```bash
npx create-eth@1.0.2 -e challenge-over-collateralized-lending challenge-over-collateralized-lending
cd challenge-over-collateralized-lending
```

## Chạy Dự Án

Mở 3 terminal và chạy các lệnh sau:

**Terminal 1 - Khởi động blockchain local:**
```bash
yarn chain
```

**Terminal 2 - Deploy smart contracts:**
```bash
yarn deploy
```

**Terminal 3 - Khởi động frontend:**
```bash
yarn start
```

Mở trình duyệt tại: http://localhost:3000

## Lệnh Thường Dùng

```bash
# Deploy lại contracts khi có thay đổi
yarn deploy --reset

# Chạy market simulation
yarn simulate
```

## Deploy Lên Testnet

**1. Tạo deployer address:**
```bash
yarn generate
yarn account
```

**2. Nạp ETH testnet vào địa chỉ deployer**

**3. Deploy contracts:**
```bash
yarn deploy --network sepolia
```

**4. Verify contracts:**
```bash
yarn verify --network sepolia
```

## Deploy Frontend Lên Vercel

**1. Cập nhật config:**

Chỉnh sửa `packages/nextjs/scaffold.config.ts`:
```typescript
targetNetworks: [chains.sepolia]
```

**2. Deploy:**
```bash
yarn vercel:login
yarn vercel --prod
```

## File Quan Trọng

- Lending Contract: `packages/hardhat/contracts/Lending.sol`
- Corn Token: `packages/hardhat/contracts/Corn.sol`
- CornDEX: `packages/hardhat/contracts/CornDEX.sol`
- MovePrice: `packages/hardhat/contracts/MovePrice.sol`
- Deploy Script: `packages/hardhat/deploy/00_deploy_contracts.ts`
- Market Simulator: `packages/hardhat/scripts/marketSimulator.ts`

## Các Trang Của App

- Home: http://localhost:3000
- Debug Contracts: http://localhost:3000/debug

## Ghi Chú

- Collateral ratio tối thiểu: 120%
- Liquidation reward: 10%
- Deposit ETH làm collateral để borrow CORN tokens
- Nếu collateral giảm xuống dưới 120%, position có thể bị liquidate
- CornDEX được dùng làm price oracle (chỉ để demo)
- Chạy `yarn simulate` để xem bot accounts tương tác với lending platform

## Side Quests (Optional)

- Flash Loans: Implement FlashLoanLiquidator.sol
- Leverage Trading: Implement Leverage.sol với open/close position functions