# Small Business Inventory Lite

An offline-first Flutter inventory tracker for small businesses. It lets a user add, edit, search, delete, and sell products while keeping inventory data on the current device.

## Features

- Dashboard with product count, inventory value, and low-stock alerts
- Product creation, editing, deletion, and validation
- Searchable inventory list
- Sales entry with stock validation that prevents overselling
- Material 3 light and dark themes
- Local persistence through Hive

## Technology

- Flutter and Dart (Dart SDK `^3.10.7`)
- Provider for in-memory UI state
- Hive and `hive_flutter` for local NoSQL storage
- Material 3

## Storage and web status

The app has no authentication, remote API, cloud synchronization, payment processing, or server-side database. Products and sales are stored only in the browser/device’s local Hive storage. On Flutter Web, this storage is browser-local and can be cleared by clearing site data; it does not sync between browsers or devices.

`hive_flutter` supports Flutter Web, so the core inventory workflow is available in a web build.

## Run locally

Install Flutter 3.41.6 or later with a Dart SDK compatible with the `environment.sdk` constraint, then run:

```bash
flutter pub get
flutter run -d chrome
```

For a mobile device, replace `chrome` with the device identifier shown by `flutter devices`.

## Validate the project

```bash
flutter analyze
flutter test
flutter build web --release
```

The production web files are written to `build/web`.

## Deploy the web build

Vercel can host the generated static Flutter Web build. Build the app locally first, then in the Vercel dashboard select **Add New → Project** and upload the `build/web` directory. Select **Other** as the framework and leave build/output settings empty because the folder already contains the production build.

For Vercel CLI, from the project directory:

```bash
flutter build web --release
npx vercel build/web --prod
```

Alternatively, GitHub Pages, Netlify, Firebase Hosting, and any static web host can serve the contents of `build/web`.

## Project structure

```text
lib/
  models/       Hive product model and manual adapter
  providers/    Inventory and theme state
  screens/      Dashboard, inventory, sales, settings, and product form
  main.dart     Hive initialization and app navigation
test/           Widget smoke test
web/            Flutter Web shell and PWA metadata
```

## Portfolio readiness

The application is suitable for a live frontend portfolio demonstration after a successful `flutter build web --release`. It accurately demonstrates local/offline inventory management; persistent multi-user accounts and cloud data would require a separate backend by design.

## Live Demo

🚀 [View Live Demo](https://small-business-inventory-lite-verce.vercel.app/)
