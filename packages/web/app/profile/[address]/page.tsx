interface PageProps {
  params: Promise<{ address: string }>;
}

export default async function ProfilePage({ params }: PageProps) {
  const { address } = await params;

  return (
    <div className="mx-auto max-w-7xl px-6 py-12">
      <h1 className="text-3xl font-bold text-white mb-4">Profile</h1>
      <p className="text-gray-500 font-mono text-sm">{address}</p>
      <p className="text-gray-600 mt-8">Coming soon</p>
    </div>
  );
}
