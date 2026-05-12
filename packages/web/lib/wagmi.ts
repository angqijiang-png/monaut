import { getDefaultConfig } from '@rainbow-me/rainbowkit';
import { monadTestnet, monadMainnet } from './chains';

export const wagmiConfig = getDefaultConfig({
  appName: 'Monaut',
  projectId: process.env.NEXT_PUBLIC_WC_PROJECT_ID ?? 'monaut-dev',
  chains: [monadTestnet, monadMainnet],
  ssr: true,
});
