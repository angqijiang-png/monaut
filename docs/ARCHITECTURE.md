# Architecture

## Overview

```
┌──────────────────────────────────────────────────────────────┐
│                        Frontend (Next.js 14)                  │
│          wagmi v2 + viem + RainbowKit + TanStack Query        │
└────────────────────────────┬─────────────────────────────────┘
                             │ JSON-RPC
                             ▼
┌──────────────────────────────────────────────────────────────┐
│                        Monad RPC                              │
│          Testnet: testnet-rpc.monad.xyz (chainId 10143)       │
│          Mainnet: rpc.monad.xyz         (chainId 143)         │
└────────────────────────────┬─────────────────────────────────┘
                             │
                             ▼
┌──────────────────────────────────────────────────────────────┐
│                      Monaut.sol (Registry)                    │
│  - registerLevelFactory(factory)                              │
│  - createLevelInstance(factory) → deploys fresh instance      │
│  - submitLevelInstance(instance) → calls validateInstance     │
└──────────┬──────────────────────────────────────┬────────────┘
           │                                      │
           ▼                                      ▼
┌─────────────────────┐                ┌─────────────────────┐
│  XxxFactory.sol     │                │  XxxFactory.sol ...  │
│  extends LevelFactory│               │  (one per level)     │
│  createInstance()   │                └─────────────────────┘
│  validateInstance() │
└────────┬────────────┘
         │ deploys
         ▼
┌─────────────────────┐
│  Xxx.sol (instance) │
│  one per player     │
└─────────────────────┘
```

## Chain configuration

| Network        | Chain ID | RPC                            | Explorer                          |
|----------------|----------|--------------------------------|-----------------------------------|
| Monad Testnet  | 10143    | https://testnet-rpc.monad.xyz  | https://testnet.monadexplorer.com |
| Monad Mainnet  | 143      | https://rpc.monad.xyz          | https://monadexplorer.com         |

## Player flow

1. Player visits `/levels` and picks a level.
2. Calls `Monaut.createLevelInstance(factory)` — a fresh contract instance is deployed for this player.
3. Player exploits the instance.
4. Calls `Monaut.submitLevelInstance(instance)` — registry calls `factory.validateInstance()`.
5. If validated, `hasCompleted[player][factory]` is set and `playerCompletionCount` increments.

## Tech stack

| Layer     | Technology                                    |
|-----------|-----------------------------------------------|
| Contracts | Solidity 0.8.20, Foundry, OpenZeppelin        |
| Frontend  | Next.js 14 (App Router), TypeScript, Tailwind |
| Web3      | wagmi v2, viem, RainbowKit, TanStack Query    |
| Monorepo  | pnpm workspaces                               |
