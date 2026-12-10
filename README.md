# Alessandro Di Nola — website migration files

Source documents for `aledinola.github.io`, using the existing website at
https://sites.google.com/site/alessandrodinolaphd/ as the content source.

The academic website is published at https://aledinola.github.io/. Each former
`/preview/` page redirects to its production address. Both the GitHub website
and the original Google Site link to PDFs at `https://aledinola.github.io/files/`.

- `files/cv/`: existing CV.
- `files/research/`: exact research PDFs linked from the existing site.
- `files/teaching/`: retrieved syllabi and teaching evaluation PDF.
- `content/`: captured source text and source fragments, including owner-approved
  editorial corrections recorded in `migration/CONTENT-EDITS.md`.
- `migration/INVENTORY.md`: results and unresolved links.
- `migration/files.json`: source URLs, original names, sizes, and SHA-256 checksums.
- `migration/links.csv` and `migration/links.json`: source-to-local link inventory.

The initial migration recovered 20 PDFs and the original homepage photo. The
GitHub Teaching page also serves 17 PDFs and one MATLAB file for Bocconi Advanced
Macroeconomics from the [course archive inventory](migration/bocconi-advanced-macroeconomics.json).
Of the original 33 unresolved links, 15 remain unresolved on the GitHub website.

The live Google Site has 28 direct PDF links across Home, Research, and Teaching.
These links open 19 distinct documents from `files/` in the visitor’s PDF viewer.
The inventory records the remaining unresolved links and their recovery status.

## Content preservation

Keep the biography, research descriptions, teaching descriptions, and documents
unchanged unless Alessandro explicitly requests an edit. The existing Google Sites
website is the authoritative source; record approved editorial changes separately.
Do not update facts from chat history or other sources during the layout migration.
Preserve third-party ownership and publication terms; no blanket license is assigned.
