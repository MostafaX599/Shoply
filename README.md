# Shoply 🛍️

A simple dark-mode e-commerce mobile app built with Flutter and the [DummyJSON Products API](https://dummyjson.com/docs/products).

## Features

- Product grid with image, title, price and rating
- Search by product title
- Details screen with description, reviews count, brand and stock
- Loading and error states with a retry button
- Favorite toggle on the details screen (not saved between visits)

## Technical highlights

- A single API request: search filters the loaded list locally
- The selected `ProductModel` is passed through the constructor
- JSON parsing with a `fromJson` factory constructor
- Separate API service class and reusable widgets

## Project structure

```
lib/
├── models/     # ProductModel
├── services/   # ApiService
├── screens/    # Products and details screens
├── widgets/    # Reusable UI components
├── theme/      # App colors
└── main.dart
```

## Getting started

```bash
git clone https://github.com/<your-username>/shoply.git
cd shoply
flutter create .
flutter pub get
flutter run
```

For release builds on Android, add the `INTERNET` permission to `AndroidManifest.xml`.

## Screenshots

| Products | Details |
|---|---|
| ![Products](screenshots/products.png) | ![Details](screenshots/details.png) |
