# StatNurse landing page

Single page expression of interest site for StatNurse, served via GitHub Pages
at https://statnurse.app.

StatNurse is a sister product to StatDoctor, same team. It helps nurses pick up
flexible extra shifts that fit their life, and helps healthcare organisations
manage and fill shifts from their own nursing pool. It is not a marketplace that
places agency nurses into facilities, and the page carries no "without the
agency" wording.

Launching early 2027.

## Stack

- Static HTML, no build step
- Registrations posted to Supabase project `ishxbkgouqmaollnbdul` via the REST
  API, using the publishable key only. Row level security is what protects the
  data, not the key.

## Files

- `index.html` - the whole landing page
- `privacy.html`, `terms.html` - linked from the forms and the footer
- `img/` - logos, founder headshot, social image
- `supabase/migrations/` - schema for the signup tables
- `CNAME` - custom domain for GitHub Pages

## Brand

The StatNurse lockup is the StatDoctor mark with the second word in plum, the
same structure StatHospital uses with gold. The mark comes from the 2022
Illustrator logo kit, not a trace of it. The wordmark is Lato Black, because the
kit's own wordmark is outlined geometry with no font embedded and its letters
spell only "StatDoctor".

| Token | Hex | Use |
|---|---|---|
| Plum | `#5B2A86` | Primary. Logo, buttons, links, accents |
| Deep plum | `#472169` | Hover states, dark sections |
| Light purple | `#6B329E` | Secondary accents only |
| Ink | `#1F1A24` | Body text |
| Slate | `#5E5666` | Secondary text |
| Blush white | `#FBF7FA` | Page ground |
| Lavender | `#EDE6F5` | Section ground |
| Soft pink | `#F2A6C8` | Decorative fill only. Never text, it fails contrast on white |

Headings are Newsreader, body is Lato, matching statdoctor.app.

Logo files: `img/statnurse-logo.png` (Ink plus plum, primary),
`img/statnurse-logo-purple.png` (all plum), `img/statnurse-logo-white.png`
(reversed, for plum and dark grounds), `img/statnurse-icon-purple.png` (mark
alone, for favicons and avatars). Set a height and let the width follow.

## Database

`supabase/migrations/006_nurse_signups.sql` is live.

`supabase/migrations/007_statnurse_eoi.sql` is **not applied yet**. It adds the
richer nurse columns and the `facility_signups` table. Until it is applied, the
page detects the PostgREST `PGRST204` response, retries with the columns 006
guarantees, and carries the extra answers in `source`. No registration is lost
either way, but the data is tidier once 007 is in.

## Updating

Edit, commit, push to `main`. GitHub Pages republishes in about a minute.

## Mirror

The same page also lives at https://statdoctor.app/statnurse, in the `website`
repo under `app/statnurse/`. Keep the copy on the two in step.
