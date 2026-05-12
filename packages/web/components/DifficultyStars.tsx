interface DifficultyStarsProps {
  difficulty: 1 | 2 | 3 | 4 | 5;
}

export function DifficultyStars({ difficulty }: DifficultyStarsProps) {
  return (
    <span className="text-yellow-400 text-sm tracking-widest">
      {'★'.repeat(difficulty)}
      <span className="text-gray-700">{'★'.repeat(5 - difficulty)}</span>
    </span>
  );
}
