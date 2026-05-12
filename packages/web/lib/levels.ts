export interface Level {
  id: number;
  slug: string;
  name: string;
  difficulty: 1 | 2 | 3 | 4 | 5;
  description: string;
}

export const LEVELS: Level[] = [
  {
    id: 1,
    slug: 'hello-monad',
    name: 'Hello Monad',
    difficulty: 1,
    description: 'TODO',
  },
  {
    id: 2,
    slug: 'fallback-trap',
    name: 'Fallback Trap',
    difficulty: 2,
    description: 'TODO',
  },
  {
    id: 3,
    slug: 'the-reentrancy',
    name: 'The Reentrancy',
    difficulty: 3,
    description: 'TODO',
  },
  {
    id: 4,
    slug: 'random-nad',
    name: 'Random Nad',
    difficulty: 2,
    description: 'TODO',
  },
  {
    id: 5,
    slug: 'parallel-trap',
    name: 'Parallel Trap',
    difficulty: 4,
    description: 'TODO',
  },
  {
    id: 6,
    slug: 'delegate-doom',
    name: 'Delegate Doom',
    difficulty: 4,
    description: 'TODO',
  },
  {
    id: 7,
    slug: 'storage-heist',
    name: 'Storage Heist',
    difficulty: 4,
    description: 'TODO',
  },
  {
    id: 8,
    slug: 'nad-oracle',
    name: 'Nad Oracle',
    difficulty: 5,
    description: 'TODO',
  },
];
