'use client';

import Link from 'next/link';
import { ConnectButton } from '@rainbow-me/rainbowkit';

export function Navbar() {
  return (
    <nav className="border-b border-gray-800 bg-black px-6 py-4">
      <div className="mx-auto flex max-w-7xl items-center justify-between">
        <div className="flex items-center gap-8">
          <Link href="/" className="text-xl font-bold text-white tracking-tight">
            Monaut
          </Link>
          <div className="flex gap-6 text-sm text-gray-400">
            <Link href="/levels" className="hover:text-white transition-colors">
              Levels
            </Link>
            <Link href="/leaderboard" className="hover:text-white transition-colors">
              Leaderboard
            </Link>
          </div>
        </div>
        <ConnectButton />
      </div>
    </nav>
  );
}
