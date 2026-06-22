import { PlaceholderPage } from "@/components/placeholder-page";

export default function AdminImportPage() {
  return (
    <PlaceholderPage
      title="Import"
      description="Upload CSVs from Google Maps / Apollo / etc. and seed the prospect pool."
      bullets={[
        "CSV upload with column mapper",
        "Dedupe vs existing prospects (UNIQUE phone)",
        "Blacklist + invalid number filtering",
        "Tracked by ImportBatch (filename, market, counts)",
      ]}
    />
  );
}
