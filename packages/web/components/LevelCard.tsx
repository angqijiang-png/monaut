import Link from 'next/link';
import { type Level } from '@/lib/levels';
import { Card } from './Card';
import { DifficultyStars } from './DifficultyStars';

interface LevelCardProps {
  level: Level;
}

export function LevelCard({ level }: LevelCardProps) {
  return (
    <Link href={`/levels/${level.slug}`}>
      <Card className="hover:border-purple-700 transition-colors cursor-pointer">
        <div className="flex items-start justify-between mb-3">
          <span className="text-xs text-gray-500 font-mono">#{String(level.id).padStart(2, '0')}</span>
          <DifficultyStars difficulty={level.difficulty} />
        </div>
        <h3 className="text-white font-semibold mb-2">{level.name}</h3>
        <p className="text-gray-500 text-sm">{level.description}</p>
      </Card>
    </Link>
  );
}
