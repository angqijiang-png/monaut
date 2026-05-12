'use client';

import { ConnectButton } from '@rainbow-me/rainbowkit';

export function ConnectWalletPrompt() {
  return (
    <div className="flex flex-col items-center gap-4 py-12 text-center">
      <p className="text-gray-400">Connect your wallet to continue</p>
      <ConnectButton />
    </div>
  );
}
