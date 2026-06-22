import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminStrikesPage() {
  return (
    <PlaceholderPage
      title="Strikes"
      description="All issued strikes, deductions, and 3/5 threshold status."
      bullets={[
        "Per-user running count (auto-trigger at 3 and 5)",
        "Issue a manual strike with reason + deduction",
        "Audit log of who issued what when",
      ]}
    />
  );
}
