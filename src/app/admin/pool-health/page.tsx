import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminPoolHealthPage() {
  return (
    <PlaceholderPage
      title="Pool Health"
      description="Burn rate, days remaining, and bucket breakdown per market."
      bullets={[
        "Charts: fresh / callback / assigned / exhausted over time",
        "Daily burn rate vs days_remaining alert",
        "PoolHealthSnapshot history (one row per market per day)",
      ]}
    />
  );
}
