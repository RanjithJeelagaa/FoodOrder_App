![FD Premium Foods — Flutter and Firebase food ordering demo](docs/banner.svg)

# Food ordering app for Flutter

Search for a dish, compare prices in rupees, and submit an order. The orders screen listens to Cloud Firestore and shows new entries first, without a manual refresh.

[Try the menu tests](#run-the-menu-tests) · [Android setup](#run-on-android) · [Explore the code](#explore-the-code)

## What you can try

- Search for **biryani** to see six regional styles, each with three variations. The full sample menu has 81 entries across six categories.
- Switch between the original menu order and price sorting. Open a dish to see its serving size, quality label and sample restaurants.
- Enter a quantity and delivery details, submit the form and check the live order list.
- Send a message through the contact form. Firestore stores messages separately from orders.

> [!IMPORTANT]
> This is a demo. The orders screen queries the entire orders collection. Use fictional details in an isolated development project. Before accepting real orders, add authentication, restrict queries and Firestore access to the order owner, and validate prices on a trusted backend.

Restaurant names and discounts are sample data. The app does not process payments, locate nearby restaurants or dispatch deliveries.

## Run the menu tests

Use Flutter with Dart 3.9.2 or a compatible later 3.x version. The tests run without Firebase credentials.

```sh
git clone https://github.com/RanjithJeelagaa/FoodOrder_App.git
cd FoodOrder_App
flutter pub get
flutter test
```

## Run on Android

1. Set up the [Flutter Android toolchain](https://docs.flutter.dev/platform-integration/android/setup) and start an emulator or connect a device.
2. In a separate [Firebase project](https://console.firebase.google.com/), register an Android app with package name `com.example.fooddel_app`.
3. Download the project's `google-services.json` to `android/app/google-services.json`. Git ignores this file.
4. Create a Cloud Firestore database. The demo needs to create documents in `orders` and `contacts` and list documents in `orders`. The current client has no sign-in flow. Keep public access disabled and use a local [Firestore emulator](https://firebase.google.com/docs/emulator-suite/connect_firestore) for unauthenticated testing.

For the standard Android emulator, add this import in [lib/main.dart](lib/main.dart) and the line below it inside `main()` after Firebase initialization, before `runApp`.

```dart
import 'package:cloud_firestore/cloud_firestore.dart';

// Inside main(), after Firebase.initializeApp() completes
FirebaseFirestore.instance.useFirestoreEmulator('10.0.2.2', 8080);
```

With the Firestore emulator running on port 8080, run `flutter run`. The app loads food photos and fonts over the network.

## Explore the code

| File | Responsibility |
| --- | --- |
| [menu.dart](lib/menu.dart) | Generates the catalog, prices and serving sizes |
| [home.dart](lib/pages/home.dart) | Search, sorting and discount cards |
| [about.dart](lib/pages/about.dart) | Dish details |
| [orderform.dart](lib/pages/orderform.dart) | Form validation and order submission |
| [order.dart](lib/pages/order.dart) | Live Firestore query sorted by server timestamp |
| [contact.dart](lib/pages/contact.dart) | Contact form and message storage |

## Contributing

Useful first contributions include a fallback for unavailable food photos and tests for search results. For UI changes, include a screenshot and the device size in your pull request.

If this example helped you build a Flutter ordering flow, consider starring the repository.
