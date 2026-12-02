# SofaLiving (Flutter)

A 7-screen handcrafted-sofa shopping app built from the supplied designs:
Home → Explore (listing + filter sheet) → Product details → Wishlist → Cart → Checkout → Order confirmation.

## Run
```bash
flutter pub get
flutter run            # or: flutter run -d chrome
```
No third-party packages. Fonts (Playfair Display, Inter) and all photos are bundled in `assets/`.

## Structure
- `lib/theme.dart` colours, text styles, ₹ formatter (Indian digit grouping)
- `lib/data.dart` product catalogue and option models
- `lib/state.dart` app state (wishlist, cart, promo, filters, orders) via `InheritedNotifier`
- `lib/screens/*` one file per screen (+ filter sheet)

## What works
Search, sort, category + filter sheet, wishlist toggle / move-to-cart, product configurator with live pricing,
cart quantity / remove / promo code (`SOFAFIRST`), checkout validation + saved addresses + payment choice,
confirmation with copyable order ref. Checkout is a demo – no real payment.
