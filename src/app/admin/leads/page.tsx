import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminLeadsPage() {
  return (
    <PlaceholderPage
      title="Leads"
      description="Every booked lead — status, setter, closer, deal value, QA flags."
      bullets={[
        "Filter by status / market / setter / closer / date",
        "Drill into call recording + QA review",
        "Manually re-route an in_progress lead",
      ]}
    />
  );
}
