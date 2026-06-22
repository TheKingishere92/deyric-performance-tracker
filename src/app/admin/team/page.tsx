import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminTeamPage() {
  return (
    <PlaceholderPage
      title="Team"
      description="All team members — onboarding, roles, status, and assignments."
      bullets={[
        "Invite new setter/closer/admin",
        "Edit role, shift assignment, closer pairing",
        "Suspend/terminate user",
      ]}
    />
  );
}
