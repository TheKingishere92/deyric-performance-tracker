import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminAlertsPage() {
  return (
    <PlaceholderPage
      title="Alerts"
      description="Outbound alerts — pool depletion, missed shifts, expiring leads, QA flags."
      bullets={[
        "Triage queue (acknowledged / resolved)",
        "Discord cron echo of recent alerts",
        "Per-alert rule configuration",
      ]}
    />
  );
}
