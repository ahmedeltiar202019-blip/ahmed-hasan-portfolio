import './globals.css';
import type { Metadata } from 'next';
export const metadata: Metadata = { title: 'Ahmed Hasan | Senior Graphic Designer', description: 'Creative design, brand identities and company profiles by Ahmed Hasan.' };
export default function RootLayout({children}:{children:React.ReactNode}) { return <html lang="en"><body>{children}</body></html>; }
