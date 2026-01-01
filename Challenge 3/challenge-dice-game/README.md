# Hướng Dẫn Chạy Dự Án Dice Game

## Yêu Cầu

- Node.js >= v20.18.3
- Yarn v1 hoặc v2+
- Git

## Cài Đặt

```bash
npx create-eth@1.0.2 -e challenge-dice-game challenge-dice-game
cd challenge-dice-game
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

- DiceGame Contract: `packages/hardhat/contracts/DiceGame.sol` (không được chỉnh sửa)
- RiggedRoll Contract: `packages/hardhat/contracts/RiggedRoll.sol` (contract tấn công)
- Deploy Script: `packages/hardhat/deploy/01_deploy_riggedRoll.ts`
- Dice Page: `packages/nextjs/app/dice/page.tsx`

## Các Trang Của App

- Home: http://localhost:3000
- Dice Game: http://localhost:3000/dice
- Debug Contracts: http://localhost:3000/debug

## Ghi Chú

- Mỗi lần roll cần gửi 0.002 ETH
- Giải thưởng ban đầu là 10% balance của contract (0.05 ETH)
- Số thắng: 0, 1, 2, 3, 4, hoặc 5
- RiggedRoll contract cần được fund trước khi sử dụng
- Chỉ owner mới có thể withdraw từ RiggedRoll contract