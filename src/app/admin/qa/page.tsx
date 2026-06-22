import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminQAPage() {
  return (
    <PlaceholderPage
      title="QA Reviews"
      description="Sampled bookings flagged for fraud or low quality."
      bullets={[
        "Queue: pending / approved / flagged_fraud / flagged_low_quality",
        "Reviewer notes + call recording playback",
        "One-click strike or bonus from review",
      ]}
    />
  );
}
