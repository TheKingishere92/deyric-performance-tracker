import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminBlacklistPage() {
  return (
    <PlaceholderPage
      title="Blacklist"
      description="DNC numbers — auto-skipped on import + dialing."
      bullets={[
        "Reason: dnc_request / wrong_number / legal / manual",
        "Add single number or upload CSV",
        "Auto-populated from prospect_dnc events",
      ]}
    />
  );
}
