import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Deyric Performance Tracker",
  description: "Sales team performance + pipeline command center.",
};

export default function RootLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="en" className="dark">
      <body className="min-h-screen bg-[#08080A] text-[#E8E8EC] antialiased">
        {children}
      </body>
    </html>
  );
}
