import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminPayoutsPage() {
  return (
    <PlaceholderPage
      title="Payouts"
      description="Pending, approved, paid, disputed — by period and user."
      bullets={[
        "Approve / dispute / mark paid",
        "Per-payout breakdown JSON (base + bonus + commission − deductions)",
        "First-10 bonus tracking",
      ]}
    />
  );
}
