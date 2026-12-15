# Emberlane

Flutter 3.35.7 • single-kitchen landing page for a sample Koramangala biryani launch.

Run from the extracted project folder

    flutter pub get
    flutter test
    flutter run -d chrome

Generate native runners if absent with `flutter create --platforms=android,ios --project-name emberlane .`. Use your own application ID and signing configuration before release. Android release builds need android.permission.INTERNET for live authentication.

## Accounts

Without configuration, both forms simulate success locally after validation. Use fictional data. Enable Email/Password in Firebase Authentication for your project and run

    flutter run -d chrome --dart-define=FIREBASE_API_KEY=YOUR_FIREBASE_WEB_API_KEY

The REST integration creates accounts and verifies logins. Only the email remains in memory for display. Reloading ends this UI session. There is no protected backend, recovery, persistent session, or order collection. Test live sign-in and signup against a staging project before deployment.

## Launch experiment

Replace the illustrative address, meal, delivery charge and times in lib/main.dart with kitchen-approved data. Replace the generated food photo with a representative portion before selling. Archivo is bundled under assets/OFL.txt.

Compare completed registrations per visitor for delivery and takeaway. If orders are added later, measure margin per fulfilled meal after ingredients, packaging, rider costs, fees, discounts and refunds. A ₹40 customer saving does not imply a ₹40 margin gain. Checkout, payments and dispatch remain separate work.

Design references

- [Swiggy delivery benefits](https://blog.swiggy.com/news/__swiggyone/)
- [DoorDash pickup and queue avoidance](https://about.doordash.com/en-us/news/pickup-now-available-via-doordash)
