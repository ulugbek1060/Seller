<div align="center">
  <img src="assets/launcher.png" width="96" height="96" alt="Seller App Icon" />

  # Seller

  A fast and simple mobile app for sales agents to log cash and credit sales, scan product IMEIs via barcode/QR camera, and instantly copy formatted sale information to the clipboard — ready to paste into Telegram or any messaging app.

  <br/>

  [<img src="https://developer.apple.com/assets/elements/badges/download-on-the-app-store.svg" height="48" alt="Download on the App Store" />](#)
  &nbsp;&nbsp;
  [<img src="https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png" height="48" alt="Get it on Google Play" />](#)

</div>

---

## Features

- **Cash & Credit sales** — choose the payment type on the first screen; each type shows only the fields it needs
- **Barcode / QR scanner** — tap the scan button on the IMEI field to open the camera and auto-fill the IMEI instantly
- **One-tap copy** — the Copy Info button formats all fields into a clean, human-readable block and copies it to the clipboard
- **Telegram-searchable** — the IMEI is written as a bare number on its own line so searching by IMEI in any Telegram chat finds the message immediately
- **Auto date** — the sale date is filled from the system clock (`dd/MM/yyyy`), no manual entry needed

## Sale fields

| Field | Cash | Credit |
|---|:---:|:---:|
| Product name | ✓ | ✓ |
| Cost | ✓ | ✓ |
| Price | ✓ | ✓ |
| IMEI (scannable) | ✓ | ✓ |
| Diller | ✓ | ✓ |
| Client name | ✓ | ✓ |
| Client phone | ✓ | ✓ |
| Down payment | — | ✓ |
| Date (auto) | ✓ | ✓ |

## Copied output example

```
Sana: 01/04/2026
Turi: Naqd
Mahsulot: iPhone 15 Pro
Tan narx: 11000000
Sotish narx: 12500000
IMEI: 359876543210123
Diller: Ali Karimov
Mijoz: Vali Toshmatov
Telefon: +998901234567
```

## Screenshots

<div align="center">
  <img src="preview/screen_1.jpg" width="220" alt="Screenshot 1" />
  &nbsp;
  <img src="preview/screen_2.jpg" width="220" alt="Screenshot 2" />
  &nbsp;
  <img src="preview/screen_3.jpg" width="220" alt="Screenshot 3" />
</div>

## Tech stack

- **Flutter** — cross-platform UI
- **mobile_scanner** — camera-based barcode & QR code scanning
- **flutter_launcher_icons** — auto-generated launcher icons for Android & iOS
