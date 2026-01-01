# Hướng Dẫn Chạy Dự Án DEX

## Yêu Cầu

- Node.js >= v20.18.3
- Yarn v1 hoặc v2+
- Git

## Cài Đặt

```bash
npx create-eth@1.0.2 -e challenge-dex challenge-dex
cd challenge-dex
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

# Chạy test
yarn test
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

- DEX Contract: `packages/hardhat/contracts/DEX.sol`
- Balloons Token: `packages/hardhat/contracts/Balloons.sol`
- Deploy Script: `packages/hardhat/deploy/00_deploy_your_contract.ts`
- DEX Page: `packages/nextjs/app/dex/page.tsx`
- Events Page: `packages/nextjs/app/events/page.tsx`

## Các Trang Của App

- Home: http://localhost:3000
- DEX: http://localhost:3000/dex
- Events: http://localhost:3000/events
- Debug Contracts: http://localhost:3000/debug

## Ghi Chú

- DEX sử dụng công thức AMM: x * y = k
- Trading fee: 0.3%
- Token Balloons (BAL) mint 1000 tokens khi deploy
- Cần approve tokens trước khi swap hoặc deposit liquidity
- Init function khởi tạo liquidity pool với tỷ lệ 1:1 (ETH:BAL)