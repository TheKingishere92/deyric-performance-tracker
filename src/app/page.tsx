import Link from "next/link";

export default function HomePage() {
  return (
    <main className="flex min-h-screen flex-col items-center justify-center gap-6 p-12">
      <div className="text-center">
        <h1 className="text-4xl font-bold tracking-tight text-[#D4A020]">
          Deyric Performance Tracker
        </h1>
        <p className="mt-2 text-sm text-[#6B7280]">
          Sign in to continue to your dashboard.
        </p>
      </div>
      <Link
        href="/login"
        className="rounded-md bg-[#D4A020] px-6 py-2.5 text-sm font-semibold text-black hover:opacity-90 transition"
      >
        Go to login
      </Link>
    </main>
  );
}
