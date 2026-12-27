# Pocket Pie store assets

App ID on both stores: `np.com.abhishekd.pocketpie`

## What to upload

| Store | Field | File |
| --- | --- | --- |
| Google Play | App icon (512 × 512) | `google_play/app-icon-512.png` |
| Google Play | Feature graphic (1024 × 500) | `google_play/feature-graphic-1024x500.png` |
| Google Play | Phone screenshots | `google_play/phone-1080x1920/` |
| Google Play | 7-inch and 10-inch tablet screenshots | `google_play/tablet-1440x2560/` |
| App Store | iPhone 6.9-inch screenshots | `app_store/iphone-6.9in-1320x2868/` |
| App Store | iPhone 6.3-inch screenshots | `app_store/iphone-6.3in-1206x2622/` |
| App Store | iPad 13-inch screenshots | `app_store/ipad-13in-2064x2752/` |

The App Store icon comes from the app build itself; `app_store/app-icon-1024.png`
is a copy. `logo/` has the logo for websites and social media. Don't upload
`source/raw/`: those are plain captures used to build the screenshots.

## Listing text

**App name** (30 max)

    Pocket Pie: Expense Tracker

**App Store subtitle** (30 max)

    Offline money manager

**Google Play short description** (80 max)

    Track spending, income and savings in rupees. Works offline, no account needed.

**App Store keywords** (100 max)

    budget,spending,money,income,rupee,nepal,npr,finance,cash,wallet,bills,savings,khata,kharcha

**Description**

    Know where your money goes.

    Pocket Pie is a simple expense tracker that works fully offline. No account, no sign-up. Your data stays on your phone.

    • Add expenses, income and transfers in a few taps
    • Keep cash, bank accounts, wallets and credit cards in one place
    • See your spending by category and your cash flow by month
    • Search and filter every transaction
    • Make your own categories
    • Lock the app with a PIN, fingerprint or face unlock
    • Back up and restore your data, or export it as CSV
    • Get a daily reminder to log your spending
    • Use it in light or dark mode
    • Choose Nepalese rupee or another currency

## Rebuilding

1. Capture screens on a simulator or emulator (never your own phone):
   `store_assets/source/capture.sh ios <device id> iphone` (also `ipad`,
   and `android <device id> android` or `android_tablet`).
2. Run `store_assets/source/build.py`; its header has the setup.
