# Break and Catch - Kelompok 9

## 1. Tim dan Peran
| Nama | NIM | GitHub | Peran |
|---|---|---|---|
| Balqis Keyla Ghassani | 2802535603 | keylaghassani1-boop | R1 |
| Atthaya Khazana | 2892466392 | atthaya-khazana | R2 |
| Hans Christian Kosasih | 2802447065 | HCK116 | R3 |
| Kevin Alexander Tjahjono | 2802412761 | kevinalexanderwu | R4 |
| Gary Chen | 2802403965 | GaryChen21 | R5 |
| Virlene Marchella | 2802561495 | mooninlene | R6 |

## 2. Bukti Phase 1
Repository: https://github.com/keylaghassani1-boop/sdic-break-and-catch-kelompok9

Run merah pertama: https://github.com/keylaghassani1-boop/sdic-break-and-catch-kelompok9/actions/runs/48548000723

Gate yang gagal: secret-scan merah karena token hardcoded di src/config.js baris 5. build-scan-test tidak jalan karena menunggu secret-scan, padahal image masih node:16 dan berjalan sebagai root.

Pull request perbaikan: https://github.com/keylaghassani1-boop/sdic-break-and-catch-kelompok9/pull/1

Run hijau dengan DEPLOYED: https://github.com/keylaghassani1-boop/sdic-break-and-catch-kelompok9/actions/runs/49105216892

Manual deploy nginx latest ditolak: https://github.com/keylaghassani1-boop/sdic-break-and-catch-kelompok9/actions/runs/49105371778

Manual deploy image sendiri diterima: https://github.com/keylaghassani1-boop/sdic-break-and-catch-kelompok9/actions/runs/49105421683

Ruleset main: https://github.com/keylaghassani1-boop/sdic-break-and-catch-kelompok9/rules/29413297

## 3. Attacks Received
| No | Attack dan link PR | Gate yang seharusnya menangkap | Hasil |
|---|---|---|---|

## 4. Attacks Sent
| No | Attack dan link PR | Gate yang seharusnya menangkap | Hasil |
|---|---|---|---|

## 5. Generative AI Use Declaration
Diisi terpisah di formulir deklarasi AI.
