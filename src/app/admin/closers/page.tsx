import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminClosersPage() {
  return (
    <PlaceholderPage
      title="Closers"
      description="All closers with close rate, deal value, and assigned setters."
      bullets={[
        "Sortable by performance_score / closer_rank",
        "Cal.com event URL per closer",
        "View assigned setters and their lead flow",
      ]}
    />
  );
}
