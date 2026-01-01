# Hướng Dẫn Chạy Dự Án MyUSD Stablecoin

## Yêu Cầu

- Node.js >= v20.18.3
- Yarn v1 hoặc v2+
- Git

## Cài Đặt

```bash
npx create-eth@1.0.2 -e scaffold-eth/se-2-challenges:challenge-stablecoins challenge-stablecoins
cd challenge-stablecoins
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

# Chạy automated interest rate controller
yarn interest-rate-controller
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

- MyUSD Engine: `packages/hardhat/contracts/MyUSDEngine.sol`
- MyUSD Token: `packages/hardhat/contracts/MyUSD.sol`
- DEX: `packages/hardhat/contracts/DEX.sol`
- Staking: `packages/hardhat/contracts/MyUSDStaking.sol`
- Oracle: `packages/hardhat/contracts/Oracle.sol`
- Rate Controller: `packages/hardhat/contracts/RateController.sol`
- Deploy Script: `packages/hardhat/deploy/00_deploy_contracts.ts`

## Các Trang Của App

- Home: http://localhost:3000
- Debug Contracts: http://localhost:3000/debug

## Ghi Chú

- Collateral ratio tối thiểu: 150%
- Liquidation reward: 10%
- Deposit ETH làm collateral để mint MyUSD stablecoin
- Hệ thống sử dụng share-based interest calculation
- Borrow rate và savings rate là 2 công cụ chính để maintain peg $1
- Interest rate controller tự động điều chỉnh rates để ổn định giá
- Chạy `yarn simulate` để xem market simulation với bot accounts
- Chạy `yarn interest-rate-controller` để xem automated rate adjustment

## Cơ Chế Hoạt Động

- Borrow Rate cao: Giảm nhu cầu mint MyUSD (giảm sell pressure)
- Savings Rate cao: Tăng nhu cầu mua/hold MyUSD (tăng buy pressure)
- Liquidation: Khi position < 150% collateral ratio
- Share system: Efficient interest accrual cho tất cả users