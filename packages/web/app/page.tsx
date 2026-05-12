import Link from 'next/link';

export default function Home() {
  return (
    <div className="flex flex-col items-center justify-center min-h-[calc(100vh-73px)] px-6 text-center">
      <h1 className="text-6xl font-bold text-white mb-4 tracking-tight">
        Monaut
      </h1>
      <p className="text-xl text-gray-400 mb-10 max-w-md">
        Web3 security challenges on Monad. Hack vulnerable contracts to level up.
      </p>
      <Link
        href="/levels"
        className="inline-flex items-center justify-center rounded-md bg-purple-600 px-8 py-3 text-base font-medium text-white hover:bg-purple-700 transition-colors"
      >
        Enter Arena
      </Link>
    </div>
  );
}
