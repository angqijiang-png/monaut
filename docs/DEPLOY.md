# Deployment

## Prerequisites

- Foundry installed (`curl -L https://foundry.paradigm.xyz | bash`)
- pnpm installed
- A funded deployer wallet on Monad Testnet

## Steps

### 1. Prepare environment

```bash
cp .env.example .env
# Fill in DEPLOYER_PRIVATE_KEY and RPC URLs
```

### 2. Deploy Monaut registry

```bash
pnpm build:contracts
pnpm --filter @monaut/contracts deploy:testnet
```

This runs `forge script script/Deploy.s.sol --rpc-url monad_testnet --broadcast`.

### 3. Deploy and register level factories

```bash
cd packages/contracts
forge script script/RegisterLevels.s.sol --rpc-url monad_testnet --broadcast
```

### 4. Update frontend contract addresses

Edit `packages/web/lib/contracts.ts` and replace the placeholder addresses with the deployed addresses from the broadcast output.

### 5. Deploy frontend to Vercel

```bash
cd packages/web
vercel --prod
```

Set the following environment variables in the Vercel project settings:

- `NEXT_PUBLIC_MONAD_TESTNET_RPC`
- `NEXT_PUBLIC_MONAD_MAINNET_RPC`
- `NEXT_PUBLIC_WC_PROJECT_ID`
