import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminCommandCenterPage() {
  return (
    <PlaceholderPage
      title="Command Center"
      description="Org-wide KPIs, live shift status, pool burn, and today's revenue."
      bullets={[
        "Live count of setters/closers by status (active/idle/break/offline)",
        "Today's bookings, qualified shows, closes, revenue",
        "Pool health snapshot per market",
        "Outstanding strikes & QA flags",
      ]}
    />
  );
}
