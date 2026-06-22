import { PlaceholderPage } from "@/components/placeholder-page";

export default async function SetterDashboardPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;
  return (
    <div className="p-6">
      <PlaceholderPage
        title={`Setter Dashboard — ${id}`}
        description="Today's call list, dial queue, dispositioning, and live stats."
        bullets={[
          "Clock in / clock out + heartbeat",
          "Today's leads_assigned queue with disposition buttons",
          "Per-day stats (dials, no-answer, VM, callback, booked)",
          "First-10 progress + tier card",
          "Notifications feed",
        ]}
      />
    </div>
  );
}
