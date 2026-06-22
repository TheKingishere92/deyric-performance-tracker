import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminLeaderboardPage() {
  return (
    <PlaceholderPage
      title="Leaderboard"
      description="Setter / closer rankings — visible to the whole team via the creed."
      bullets={[
        "Tabs: Today / Week / Month",
        "Top 3 highlighted with tier message",
        "Sortable by score, booked, qualified shows, closes",
      ]}
    />
  );
}
