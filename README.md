# Setu

Setu is an Android-friendly prototype for finding government health and hospital support. It presents simple scheme summaries, eligibility details, required documents, and links to official sources. English, Hindi, and Marathi are available. Scheme information is a curated starter catalogue, not a complete or live eligibility service.

## Run locally

Install Node.js, open a terminal in this folder, then run:

```powershell
node server.mjs
```

Open `http://localhost:4173`. To open the prototype from a phone on the same Wi-Fi, use the computer's local IP with port `4173`.

On Windows, `Open-Setu.ps1` is also provided as a convenience launcher.

## Run on Android offline

Copy `releases/Setu-Health-Offline.html` to the phone and open it from the Files app in Chrome. The catalogue is bundled in this single file. Internet access is needed for official portals and external patient-support resources.

## Project contents

- `index.html`, `translations.js`, `assets/`, `manifest.webmanifest`, and `sw.js` — app source and visual assets.
- `server.mjs` and `Open-Setu.ps1` — local preview server and Windows launcher.
- `releases/` — standalone Android-friendly offline build.
- `screenshots/` — six prototype screenshots and a ZIP pack.
- `presentations/` — project overview and problem/solution slide decks.

## Catalogue and sources

The prototype groups schemes around general hospital cover, maternity and newborn care, adults aged 70+, disability-related support, and cancer or serious illness. It includes national programmes and Maharashtra's MJPJAY programme. Government scheme information links to official sources. A separate non-government patient-support section describes NGO and trust referrals through Tata Memorial Hospital; support is assessed individually and is not guaranteed.

The linked official source controls current eligibility, documents, participating hospitals, and application steps. Do not treat the prototype as an official government service.

Primary sources include the National Health Authority, Government of Maharashtra, Ministry of Health and Family Welfare, Ministry of Women and Child Development, Department of Empowerment of Persons with Disabilities, and Tata Memorial Hospital. Source links are embedded with the corresponding scheme details in the app.
