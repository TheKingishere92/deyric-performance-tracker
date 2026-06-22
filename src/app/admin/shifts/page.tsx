import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminShiftsPage() {
  return (
    <PlaceholderPage
      title="Shifts"
      description="Define shifts by market, timezone, hours, active days, and lead allocation."
      bullets={[
        "CRUD on shifts (us_east, us_central, us_west, uk)",
        "Per-shift leads_per_setter quota",
        "Live preview of who is on each shift right now",
      ]}
    />
  );
}
