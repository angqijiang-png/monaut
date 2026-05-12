'use client';

export function LevelActions() {
  return (
    <div className="flex gap-4">
      <button
        onClick={() => console.log('create instance stub')}
        className="rounded-md bg-purple-600 px-6 py-2 text-sm font-medium text-white hover:bg-purple-700 transition-colors"
      >
        Create Instance
      </button>
      <button
        onClick={() => console.log('submit stub')}
        className="rounded-md border border-gray-700 px-6 py-2 text-sm font-medium text-gray-300 hover:border-gray-500 hover:text-white transition-colors"
      >
        Submit
      </button>
    </div>
  );
}
