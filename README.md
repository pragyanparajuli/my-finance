# My Finance — free personal finance tracker

A responsive, installable-web-app starter for iPhone and desktop. It supports email/password sign-in, cloud-synchronised accounts/transactions/rules through Supabase, statement import from Excel/CSV, Excel/CSV export, and automatic keyword categorisation.

## What is free, and what is not

- App code, GitHub Pages hosting, Supabase client library, SheetJS community library and the included categorisation rules can be used without a paid subscription, subject to each provider's current free-tier limits and terms.
- Supabase Free is a hosted service with quotas and possible inactivity/pause policies. It is not a lifetime guarantee. Review current pricing and privacy terms before relying on it.
- No paid AI API is used. Categorisation is local keyword/rule matching, not generative AI.
- The app does not connect directly to bank accounts. You export statements from each bank/wallet and import them here.

## 1. Create your free Supabase backend

1. Create a project at https://supabase.com/ . Choose a strong database password and keep it private.
2. In the project dashboard, open **SQL Editor**, create a query, paste all of `schema.sql`, and run it.
3. Open **Project Settings → API** (or **Data API / API Keys**, depending on dashboard version).
4. Copy the **Project URL** and the **publishable/anon key**. Never use a `service_role` or secret key in this browser app.
5. Open `index.html` in a text editor and replace:
   - `YOUR_SUPABASE_PROJECT_URL` with the Project URL.
   - `YOUR_SUPABASE_ANON_KEY` with the publishable/anon key.
6. In Supabase **Authentication → URL Configuration**, add your deployed GitHub Pages URL to **Site URL** and **Redirect URLs**. During local testing, add `http://localhost:8000/**` too.
7. In **Authentication → Providers → Email**, decide whether to require email confirmation. If confirmation is enabled, configure SMTP for reliable delivery; the built-in service may be limited. You can disable confirmation for a private personal project, but use a strong password.

## 2. Test locally

From this folder, run a local static server, for example:

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000` in a browser. Do not test by double-clicking the HTML file because auth redirects and browser module/CDN behaviour can differ under `file://`.

Create your account, add a bank/wallet account, add a test transaction, and test import/export with a small redacted statement before uploading real data.

## 3. Publish free with GitHub Pages

1. Create a private or public GitHub repository (if using GitHub Pages, check the current plan's repository/Pages restrictions; public repositories are the straightforward free route).
2. Upload `index.html`, `manifest.webmanifest`, `icon.svg`, and optionally `README.md`. Do not upload bank statements, passwords, database passwords, or service-role keys.
3. In repository **Settings → Pages**, publish from the `main` branch and root folder.
4. Copy the resulting HTTPS URL into Supabase Authentication's Site URL and Redirect URLs.
5. Open the HTTPS site on iPhone in Safari → Share → Add to Home Screen. On desktop, open the same URL and sign in with the same account.

## 4. Importing statements

- Export a statement from your bank/wallet as `.xlsx`, `.xls`, or `.csv`.
- The first sheet should have a header row containing recognisable names such as Date, Description/Particulars/Narration, Debit, Credit, or Amount.
- Choose the corresponding account and import. The importer uses the first worksheet only.
- Review a sample preview before importing. Import uses a per-user/account/date/amount/description duplicate key. This is helpful but not perfect: two genuine identical transactions on the same date can be treated as duplicates. If you need to import those, edit the statement description or use a different import strategy.
- The first version supports Gregorian dates. Nepali Bikram Sambat dates and unusual bank-specific formats may need conversion or a custom parser.
- Check that bank statements express debit/credit in the expected columns. Some exports use negative values or separate transaction types differently.

## 5. Important financial and security notes

- Use only the Supabase publishable/anon key in the front-end. Row Level Security is enabled in `schema.sql`; never disable it.
- Anyone who can access your Supabase project can administer its database. Protect your Supabase account with a unique password and MFA.
- Data is synchronised to Supabase over the internet. It is not strictly local-only. Export periodic encrypted backups and protect downloaded spreadsheets.
- The app calculates account balances as opening balance plus signed transactions. Manual transfers create a matching debit and credit in the two selected accounts. Test transfers and imported statements carefully before relying on the balances.
- This starter does not yet include editing/deleting individual transactions, attachments, multi-currency, recurring transactions, scheduled backups, bank API sync, offline write queue, or AI API categorisation.

## Files

- `index.html` — app interface and client-side logic.
- `schema.sql` — database tables, indexes and row-level security policies.
- `manifest.webmanifest` and `icon.svg` — installable PWA metadata and icon.
