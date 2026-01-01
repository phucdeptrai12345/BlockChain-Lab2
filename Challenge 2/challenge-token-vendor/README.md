# Hướng Dẫn Chạy Dự Án Token Vendor

## Yêu Cầu

- Node.js >= v20.18.3
- Yarn v1 hoặc v2+
- Git

## Cài Đặt

```bash
npx create-eth@1.0.2 -e challenge-token-vendor challenge-token-vendor
cd challenge-token-vendor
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

- YourToken Contract: `packages/hardhat/contracts/YourToken.sol`
- Vendor Contract: `packages/hardhat/contracts/Vendor.sol`
- Deploy Script: `packages/hardhat/deploy/01_deploy_vendor.ts`
- Token Vendor Page: `packages/nextjs/app/token-vendor/page.tsx`
- Events Page: `packages/nextjs/app/events/page.tsx`

## Các Trang Của App

- Home: http://localhost:3000
- Token Vendor: http://localhost:3000/token-vendor
- Events: http://localhost:3000/events
- Debug Contracts: http://localhost:3000/debug

## Ghi Chú

- Token mặc định mint 1000 tokens với 18 decimals
- Giá mua/bán: 100 tokens = 1 ETH
- Cần approve tokens trước khi sell lại cho Vendor
- Owner có thể withdraw ETH từ Vendor contract