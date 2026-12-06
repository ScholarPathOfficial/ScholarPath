import type { Metadata } from "next";
import "./globals.css";
export const metadata: Metadata = {
  title: "ScholarPath | Scholarship Opportunities",
  description: "Explore scholarship opportunities and submit an application through ScholarPath."
};
export default function RootLayout({children}:{children:React.ReactNode}) {
  return <html lang="en"><body>{children}</body></html>;
}