import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminProspectsPage() {
  return (
    <PlaceholderPage
      title="Prospects"
      description="The dialable universe — fresh, callback, exhausted, dead, DNC."
      bullets={[
        "Filter by market, pool_status, attempts",
        "Bulk move prospects between buckets",
        "Manually flag DNC / blacklist",
      ]}
    />
  );
}
