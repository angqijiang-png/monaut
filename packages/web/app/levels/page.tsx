import { LEVELS } from '@/lib/levels';
import { LevelCard } from '@/components/LevelCard';

export default function LevelsPage() {
  return (
    <div className="mx-auto max-w-7xl px-6 py-12">
      <h1 className="text-3xl font-bold text-white mb-2">Levels</h1>
      <p className="text-gray-400 mb-8">Choose a challenge and start hacking.</p>
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-4">
        {LEVELS.map((level) => (
          <LevelCard key={level.id} level={level} />
        ))}
      </div>
    </div>
  );
}
