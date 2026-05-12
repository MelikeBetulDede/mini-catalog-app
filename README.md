````md
# Mini Catalog App

Mini Catalog App is a Flutter-based shopping catalog application that allows users to browse products, search products dynamically, view detailed product information, and manage a simple shopping cart interface.

The application fetches product data from a remote API.

---

# Features

- Product listing from API
- Dynamic product search
- Product detail screen
- Add products to cart
- Remove products from cart
- Checkout page
- Card information validation
- Payment completion flow

---

# Technologies Used

- Flutter
- Dart
- HTTP Package
- Shared Preferences
- Material Design

---

# Flutter Version

```bash
Flutter SDK: ^3.11.5
Dart SDK: 3.11.5
````

---

# Project Structure

```bash
lib/
│
├── components/
│   └── product_card.dart
│
├── models/
│   └── product_model.dart
│
├── services/
│   └── api_service.dart
│
├── views/
│   ├── home_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
│   └── checkout_screen.dart
│
└── main.dart
```

---

# Screens

## Home Screen

* Displays all products
* Search bar for filtering products
* Product grid view
* Navigation to cart page

## Product Detail Screen

* Displays product image
* Product name and tagline
* Product description
* Add to cart button

## Cart Screen

* Displays selected products
* Remove product from cart
* Empty cart state
* Checkout button

## Checkout Screen
- Card holder information
- Card number validation
- CVV validation
- Expiry date input
- Payment completion
---

# API Used

```bash
https://wantapi.com/products.php
```

---

# Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.8
  shared_preferences: ^2.5.5
  http: ^1.6.0
```

---

# Installation and Running Steps

## 1. Clone the Repository

```bash
git clone https://github.com/MelikeBetulDede/mini-catalog-app.git
```

---

## 2. Open the Project Folder

```bash
cd mini-catalog-app
```

---

## 3. Install Dependencies

```bash
flutter pub get
```

---

## 4. Run the Application

```bash
flutter run
```

---

# Requirements

Before running the project, make sure you have installed:

* Flutter SDK
* Dart SDK
* Android Studio or VS Code
* Android Emulator or Physical Device

---
```
```
