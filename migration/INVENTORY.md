# Migration inventory — 6 December 2026

## Bocconi materials on the GitHub Teaching page — 10 December 2026

The Advanced Macroeconomics course (Fall 2011–2013) links to 17 PDFs and one MATLAB file from the owner's synced Bocconi course archive. The [file inventory](bocconi-advanced-macroeconomics.json) records each link label, former destination, archive-relative filename, last-modified time in UTC, repository path, byte count, and SHA-256 checksum. Among matching versions, the most recently modified archive file was selected. The Class 5 link uses the problem set solutions PDF named in its former Dropbox URL.

These 18 replacements apply to the GitHub Teaching page. The Google Site capture and its historical link inventory below retain the original destinations. Of the 33 legacy links listed below, 15 remain unresolved on the GitHub website.

## Documents on the live Google Site

The Google Site links to 19 distinct PDFs served at `https://aledinola.github.io/files/`. Home has 3 document links, Research has 19, and Teaching has 6. The title and “Paper PDF” for *The Aggregate Consequences of Tax Evasion* both open the same repository PDF. The collection also retains `minwage_gender.pdf` from the original import. The current Research entry for that article links to its DOI.

On 6 December, signed-out requests verified all 28 published replacements. All 20 GitHub PDFs matched the recorded SHA-256 checksums. The current destinations are in `links.csv` and `links.json`. The latter retains the previous provider addresses in `original_href` for the replaced links. The original file imports are documented in `files.json`.

## Imported files

- 20 original PDFs copied: 1 CV, 13 research documents, and 6 teaching documents.
- All copied files retain their downloaded bytes. File sizes were checked against provider metadata where supplied, PDF signatures and page counts were checked, and SHA-256 checksums were recorded.
- Home and Research include the owner-approved editorial corrections documented in `CONTENT-EDITS.md`. Teaching and Contact retain their captured wording. `page-content.json` retains content fragments and link placement; original captures remain available in Git history.
- Research also includes the approved, published presentation update recorded in [RESEARCH-DRAFT.md](RESEARCH-DRAFT.md): four-section navigation and native collapsible groups. Its capture includes all collapsed bodies and updated section-to-local link mappings. Titles, abstracts, and coauthors are unchanged.
- The Heterogeneous Agents Macro subpage returned no textual content blocks. It has not been assumed to contain recoverable material.
- The academic site is published at the root of GitHub Pages. Each former preview page redirects to its corresponding production page.
- The recovered documents and preserved content are imported into `aledinola/aledinola.github.io`.

## Copied documents

| Source page | Original file | Repository copy | Pages |
| --- | --- | --- | --- |
| home | DiNola_Alessandro_CV_2026.pdf | [files/cv/DiNola_Alessandro_CV_2026.pdf](../files/cv/DiNola_Alessandro_CV_2026.pdf) | 3 |
| home, research | DP21822.pdf | [files/research/DP21822.pdf](../files/research/DP21822.pdf) | 54 |
| home, research | DKLW_072026.pdf | [files/research/DKLW_072026.pdf](../files/research/DKLW_072026.pdf) | 66 |
| research | minwage_gender.pdf | [files/research/minwage_gender.pdf](../files/research/minwage_gender.pdf) | 81 |
| research | DiNolaKocharkovSchollTkhirWang.pdf | [files/research/DiNolaKocharkovSchollTkhirWang.pdf](../files/research/DiNolaKocharkovSchollTkhirWang.pdf) | 52 |
| research | DiNolaKocharkovSchollTkhirWang_2023.pdf | [files/research/DiNolaKocharkovSchollTkhirWang_2023.pdf](../files/research/DiNolaKocharkovSchollTkhirWang_2023.pdf) | 50 |
| research | DKW_RED_Final_MainText.pdf | [files/research/DKW_RED_Final_MainText.pdf](../files/research/DKW_RED_Final_MainText.pdf) | 46 |
| research | DKW_Online_Appendix.pdf | [files/research/DKW_Online_Appendix.pdf](../files/research/DKW_Online_Appendix.pdf) | 22 |
| research | DiNolaKocharkovSchollTkhirRevision2.pdf | [files/research/DiNolaKocharkovSchollTkhirRevision2.pdf](../files/research/DiNolaKocharkovSchollTkhirRevision2.pdf) | 57 |
| research | DiNola etal Envelope wages hidden production and labor productivity 2019.pdf | [files/research/DiNola_etal_Envelope_wages_hidden_production_and_labor_productivity_2019.pdf](../files/research/DiNola_etal_Envelope_wages_hidden_production_and_labor_productivity_2019.pdf) | 30 |
| research | Parallelization_Mex_2025.pdf | [files/research/Parallelization_Mex_2025.pdf](../files/research/Parallelization_Mex_2025.pdf) | 36 |
| research | Dinola_CashPaper_2019_2.pdf | [files/research/Dinola_CashPaper_2019_2.pdf](../files/research/Dinola_CashPaper_2019_2.pdf) | 48 |
| research | dinola_capital_misallocation_2023.pdf | [files/research/dinola_capital_misallocation_2023.pdf](../files/research/dinola_capital_misallocation_2023.pdf) | 43 |
| research | DiNola_Ferrari_DiffFert_2019_3.pdf | [files/research/DiNola_Ferrari_DiffFert_2019_3.pdf](../files/research/DiNola_Ferrari_DiffFert_2019_3.pdf) | 67 |
| teaching | syllabus_macro_II_part2.pdf | [files/teaching/syllabus_macro_II_part2.pdf](../files/teaching/syllabus_macro_II_part2.pdf) | 2 |
| teaching | MicroIV_syllabus_part2.pdf | [files/teaching/MicroIV_syllabus_part2.pdf](../files/teaching/MicroIV_syllabus_part2.pdf) | 2 |
| teaching | DiNola_seminar.pdf | [files/teaching/DiNola_seminar.pdf](../files/teaching/DiNola_seminar.pdf) | 5 |
| teaching | [AdvMacro2] syllabus_SS19.pdf | [files/teaching/AdvMacro2_syllabus_SS19.pdf](../files/teaching/AdvMacro2_syllabus_SS19.pdf) | 3 |
| teaching | syllabus_DSGE.pdf | [files/teaching/syllabus_DSGE.pdf](../files/teaching/syllabus_DSGE.pdf) | 6 |
| teaching | dinola_advmacro_AY_2011-2012_20285_44677_31.pdf | [files/teaching/dinola_advmacro_AY_2011-2012_20285_44677_31.pdf](../files/teaching/dinola_advmacro_AY_2011-2012_20285_44677_31.pdf) | 1 |

## Unresolved document links

31 links use the former Google Sites document viewer. Each returned a viewer shell without an identifiable document/download. One representative viewer refresh returned an empty destination (`rd`). These files have not been replaced by similarly named or newer files.
Two older Dropbox links returned access denied from the connected Dropbox service.

On 6 December, all 31 Google viewers still returned an empty document destination on refresh. Both original Dropbox URLs returned error pages for preview and download. The owner's Bocconi teaching archive contains files named `handout_class3.m` and `pset5_2013_solutions.pdf`, but the original links could not establish their exact versions. All 33 unresolved links remain in place.

| Page | Link label | Original link | Status |
| --- | --- | --- | --- |
| research | older wp | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjcyYjZlYjY4MmEyNDQ0NWE) | unresolved_legacy_google_sites_viewer |
| research | Slides | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjdlYmRjMmUzMDQ0NmQ5MWU) | unresolved_legacy_google_sites_viewer |
| research | Daniel Belchior and Catarina Reis: "Fixed exchange rates and nominal rigidities in a small open economy" | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjQ1MjA4NmFiY2Q4NGRhMmE) | unresolved_legacy_google_sites_viewer |
| research | Giuliano Curatola and Ester Faia: "Divergent Risk-Attitudes and Endogenous Collateral Constraints" | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjEyNDZkYjY5YzllY2E2MjI) | unresolved_legacy_google_sites_viewer |
| research | Eric Girardin and Moussa Fall: China's Capital Inflow Measures: an Assessment from Goods Pricing Strategies and the Forward Exchange Rate for the RMB | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjI2MmFmZDIxMzUwYTBmZTY) | unresolved_legacy_google_sites_viewer |
| research | Luisa Lambertini and Abhik Mukherjee: "Is Bank Capital Regulation Costly for Firms? - Evidence from Syndicated Loans" | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjM1NDU5NTkzYTgzNWQ4ZDk) | unresolved_legacy_google_sites_viewer |
| research | F. Buera and B. Moll: "Aggregate implications of a Credit Crunch | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjEyOTQxMTcyZDI1MGJhNDk) | unresolved_legacy_google_sites_viewer |
| teaching | syllabus 2011 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjRmMzYyMTI3Nzg2YjY0OGM) | unresolved_legacy_google_sites_viewer |
| teaching | syllabus 2012 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjM4NDc2OTNiODg1YWRlNzI) | unresolved_legacy_google_sites_viewer |
| teaching | syllabus 2013 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjczNDZkOGVmZjkwMjBhOTk) | unresolved_legacy_google_sites_viewer |
| teaching | Class 1 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjY5YTc4ZTEzZmZkNzgyY2M) | unresolved_legacy_google_sites_viewer |
| teaching | Class 2 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjEwMWI2MDgwYTQ4ZGVjZDE) | unresolved_legacy_google_sites_viewer |
| teaching | Class 3 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OmU0NTEwNzFlN2I5Y2YzZg) | unresolved_legacy_google_sites_viewer |
| teaching | matlab | [Source](https://www.dropbox.com/s/4jrr827c9w0lr7t/handout_class3.m?dl=0) | unresolved_dropbox_access_denied |
| teaching | Class 4 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjU0MjZiYmI1YTAwZDJlNWI) | unresolved_legacy_google_sites_viewer |
| teaching | Class 5 | [Source](https://www.dropbox.com/s/ey0ol7qf4gnm72k/pset5_2013_solutions.pdf?dl=0) | unresolved_dropbox_access_denied |
| teaching | Problem Set 1 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjYwNzdlMjg0MDljNzQwMjY) | unresolved_legacy_google_sites_viewer |
| teaching | Problem Set 2 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjVmZWMwMWFjOWEzMjllODg) | unresolved_legacy_google_sites_viewer |
| teaching | Problem Set 3 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjVlODhmNDM4ZDgxMjZkYzU) | unresolved_legacy_google_sites_viewer |
| teaching | Problem Set 4 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjI0MDk0NjdhODg2MDc4Yjg) | unresolved_legacy_google_sites_viewer |
| teaching | Problem Set 5 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjUxMjdkMGJmZmE1NDkzNWY) | unresolved_legacy_google_sites_viewer |
| teaching | Problem Set 6 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjQ4MWRjODc4MDhjYzk0MGE) | unresolved_legacy_google_sites_viewer |
| teaching | here | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjViMzJiYjMzZjliYzkwZTE) | unresolved_legacy_google_sites_viewer |
| teaching | Handout on Log-Linearization | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjU5N2I2ZjVjNTNhNmZjMDA) | unresolved_legacy_google_sites_viewer |
| teaching | Monopolistic competition | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjY1ZTgxMzA4OGFlMTNlYjI) | unresolved_legacy_google_sites_viewer |
| teaching | syllabus | [Source](https://drive.google.com/viewerng/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OmE5ZjFmOTU3NzJhOWU5Ng) | unresolved_legacy_google_sites_viewer |
| teaching | Class 1 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjMzMWExZDliYjk4ZmI0YjY) | unresolved_legacy_google_sites_viewer |
| teaching | Class 2 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjYzZGQxZDYxODRhYTAyOQ) | unresolved_legacy_google_sites_viewer |
| teaching | Class 3 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjZhNjYxZDZmMTIzMzE5ODU) | unresolved_legacy_google_sites_viewer |
| teaching | Class 4 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjY0MTIyNWM0ZDM5ODliMGQ) | unresolved_legacy_google_sites_viewer |
| teaching | here | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjEzYTFmZjI1NzZiNDhlMzA) | unresolved_legacy_google_sites_viewer |
| teaching | Class 5 | [Source](https://docs.google.com/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjM1Y2VlY2EwZDI5Y2JlNTg) | unresolved_legacy_google_sites_viewer |
| teaching | syllabus | [Source](https://drive.google.com/viewerng/viewer?a=v&pid=sites&srcid=ZGVmYXVsdGRvbWFpbnxhbGVzc2FuZHJvZGlub2xhcGhkfGd4OjQ1MjdkMmU0YWM2ZWJiYzE) | unresolved_legacy_google_sites_viewer |

## Profile photo

The earlier image URL returned HTTP 403. The current Google Site supplied the original 241 × 263 PNG on 6 December 2026. Its bytes are stored in `assets/home-photo.png`; `images.json` records the source page, retrieval URL, byte count, and SHA-256 checksum.

## External references

Publisher article pages, DOI links, professional profiles, institutional systems, social posts, and separate code/course repositories remain recorded as external references. They are not direct downloadable attachments, and their contents were not republished.
The linked-file inventory, rather than the entire Google Drive folder, determines scope. Unlinked drafts and old CV versions were not copied.

## Next step

Recover unresolved documents from verified originals before calling the complete site migration finished. Use `migration/files.json` to verify document bytes.
