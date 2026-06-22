import { PlaceholderPage } from "@/components/placeholder-page";

export default async function CloserDashboardPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;
  return (
    <div className="p-6">
      <PlaceholderPage
        title={`Closer Dashboard — ${id}`}
        description="Today's appointments, in-progress leads, and revenue."
        bullets={[
          "Today's Cal.com bookings",
          "Disposition: closed_won / closed_lost / no_show / unqualified",
          "Deal-value entry triggers payment_collected event",
          "Per-day stats (leads_received, close_rate, deal_value)",
          "Notifications feed",
        ]}
      />
    </div>
  );
}
