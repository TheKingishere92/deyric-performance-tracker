import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminSettersPage() {
  return (
    <PlaceholderPage
      title="Setters"
      description="All setters with performance score, tier, today's stats, and quota progress."
      bullets={[
        "Sortable by performance_score / setter_rank",
        "Bulk reassign to a different closer",
        "First-10-bonus progress tracker",
      ]}
    />
  );
}
