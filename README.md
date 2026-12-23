<p align="center">
  <img src="assets/icon/BuyOn_app_icon.png" alt="BuyOn app icon" width="96" />
</p>

<h1 align="center">BuyOn · Flutter Catalog App</h1>

<p align="center">
  A Flutter shopping catalog with an animated login, product details, and a cart that keeps a live total.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/State-VxStore-FF8A3D?style=flat-square" alt="VxStore" />
  <img src="https://img.shields.io/badge/Status-Complete-0A0A0B?style=flat-square" alt="Status: complete" />
</p>

<p align="center">
  <img src="assets/images/login_image.png" alt="BuyOn login illustration" width="480" />
</p>

---

## Overview

My first Flutter app. It loads a product catalog from JSON, shows each product on a detail page with a hero animation, and lets you build a cart whose total updates as you add or remove items. Cart state is handled with `VxStore` mutations from `velocity_x`.

## Features

- **Animated login**: a validated username and password form whose button morphs into a check mark before it opens the catalog (UI only, no backend auth).
- **Product catalog**: products loaded from `assets/files/catalog.json`, with cached network images (`cached_network_image`).
- **Product details**: a dedicated page with the full description, price and a hero image transition.
- **Cart**: add and remove items with `VxStore` mutations and see the total update live.
- **Light and dark themes**: follows the system setting.
- **Branding**: BuyOn launcher icon and light/dark native splash screens.

## Tech stack

| Layer | Technology |
| :--- | :--- |
| Framework | Flutter (Dart SDK `^3.8.0`) |
| State management | `velocity_x` (`VxStore`, `VxMutation`) |
| Data | Local JSON (`rootBundle`), `http` ready for a remote catalog |
| UI | `velocity_x`, `google_fonts`, `cached_network_image` |
| Branding | `flutter_launcher_icons`, `flutter_native_splash` |

## Project structure

```text
lib/
├── core/        # VxStore holding the catalog and cart
├── models/      # Catalog item and cart models, add/remove mutations
├── pages/       # Login, home catalog, product detail and cart screens
├── utils/       # Route names
└── widgets/     # Catalog header, list, images, add-to-cart button, themes
```

To load the catalog from an API instead of the bundled JSON, swap the two commented `http` lines in `lib/pages/home_page.dart`.

## Run it locally

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.32 or later) and an emulator or a connected device.

```bash
git clone https://github.com/MrHaseebKhalid/flutter_catalog_app.git
cd flutter_catalog_app
flutter pub get
flutter run
```

## Status

Complete. Built in 2025 as my first Flutter project. Checkout is intentionally not implemented: the Buy button shows a "not supported yet" message.

## Author

**Haseeb Khalid** · [mrhaseebkhalid.com](https://mrhaseebkhalid.com) · [GitHub](https://github.com/MrHaseebKhalid) · [LinkedIn](https://linkedin.com/in/mrhaseebkhalid)
