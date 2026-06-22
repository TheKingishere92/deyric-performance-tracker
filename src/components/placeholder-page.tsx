import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";

interface PlaceholderPageProps {
  title: string;
  description: string;
  bullets?: string[];
}

export function PlaceholderPage({
  title,
  description,
  bullets,
}: PlaceholderPageProps) {
  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold tracking-tight text-[#D4A020]">
          {title}
        </h1>
        <p className="mt-1 text-sm text-[#6B7280]">{description}</p>
      </div>

      <Card>
        <CardHeader>
          <CardTitle className="text-base">Coming soon</CardTitle>
          <CardDescription>This screen is a stub for now.</CardDescription>
        </CardHeader>
        {bullets && bullets.length > 0 && (
          <CardContent>
            <ul className="list-disc space-y-2 pl-5 text-sm text-[#E8E8EC]">
              {bullets.map((b) => (
                <li key={b}>{b}</li>
              ))}
            </ul>
          </CardContent>
        )}
      </Card>
    </div>
  );
}
