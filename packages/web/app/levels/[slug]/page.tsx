import { LEVELS } from '@/lib/levels';
import { notFound } from 'next/navigation';
import { DifficultyStars } from '@/components/DifficultyStars';
import { LevelActions } from './LevelActions';

interface PageProps {
  params: Promise<{ slug: string }>;
}

export default async function LevelPage({ params }: PageProps) {
  const { slug } = await params;
  const level = LEVELS.find((l) => l.slug === slug);
  if (!level) notFound();

  return (
    <div className="mx-auto max-w-5xl px-6 py-12">
      <div className="mb-8">
        <span className="text-xs text-gray-500 font-mono">
          Level #{String(level.id).padStart(2, '0')}
        </span>
        <h1 className="text-3xl font-bold text-white mt-1 mb-2">{level.name}</h1>
        <DifficultyStars difficulty={level.difficulty} />
      </div>

      <div className="rounded-lg border border-gray-800 bg-gray-950 p-4 mb-6 font-mono text-sm text-gray-400">
        <pre>{'// TODO'}</pre>
      </div>

      <LevelActions />
    </div>
  );
}

export function generateStaticParams() {
  return LEVELS.map((l) => ({ slug: l.slug }));
}
