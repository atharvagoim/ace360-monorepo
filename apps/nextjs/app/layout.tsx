import type { Metadata } from "next";
import "@fontsource/dm-sans/400.css";
import "@fontsource/dm-sans/500.css";
import "@fontsource/dm-sans/600.css";
import "@fontsource/eb-garamond/400.css";
import "@fontsource/eb-garamond/500.css";
import "./globals.css";

export const metadata: Metadata = {
  title: "SOFALIVING — Bespoke Sofas for Modern Indian Homes",
  description:
    "Precision-tailored seating crafted with kiln-dried teak frames, high-density foams and over 120 artisan fabrics. Customise in real time.",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
