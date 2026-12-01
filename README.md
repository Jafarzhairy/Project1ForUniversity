<p align="center">
  <img src="images/logo.png" alt="Symphony logo" width="120"/>
</p>

<h1 align="center">Symphony 🎻</h1>

<p align="center">
  A mobile marketplace for musical instruments: buy, sell, rent, and learn, all in one app.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/State-GetX-8A2BE2" />
  <img src="https://img.shields.io/badge/Grade-97%2F100-success" />
</p>

---

## 🎓 About the Project

**Symphony** is my **Project 2** for the **third year** of university. The project received a final grade of **97 / 100**.

It was built by a team, and **I was the Flutter developer**. I built the whole mobile app: UI, state management, API integration, and real-time features. The app talks to a separate REST backend.

## ✨ Features

- **Authentication**: sign up and log in with email or with **Google Sign-In**, OTP verification, and password reset.
- **Account verification**: upload an ID card or passport and a personal photo to unlock professional seller features.
- **Shop**: browse instruments by category (Ouds, Pianos, Guitars, Violins, Drums, Saxophones, Flutes, Bass Guitars, Cellos, Trumpets), filter by price range, and view details.
- **Sell**: list a new instrument with photos (up to 3), a 30-second audio sample, a 30-second video, its condition (new or used), price, quantity, and location. Sellers can also say whether the price is negotiable.
- **Rent**: rent instruments at a daily price and manage rental requests.
- **Learn**: masterclasses with video lessons and PDF material.
- **Cart and checkout**: cart summary, checkout sheet, and order tracking under *My Orders*.
- **Favorites**: save instruments for later.
- **Seller profiles and ratings**: view sellers and rate them.
- **Real-time notifications** through Pusher channels.
- **Localization**: full **Arabic 🇸🇦 and English 🇬🇧** support.
- **Dark and light themes**.

## 🛠 Tech Stack

| Area | Tools |
|------|-------|
| Framework | Flutter (Dart) |
| State management and routing | GetX |
| Networking | `http` (REST API) |
| Real-time | `dart_pusher_channels` |
| Storage | `shared_preferences`, `get_storage`, `flutter_secure_storage` |
| Auth | `google_sign_in`, `pinput` (OTP) |
| Media | `image_picker`, `file_picker`, `audioplayers`, `video_player`, `flutter_pdfview` |
| UI | `flutter_screenutil`, `flutter_rating_bar`, `dotted_border`, `drop_down_list` |

## 📁 Project Structure

```
lib/
├── Components/     # Reusable widgets, dialogs, helpers, and translations (ar / en)
├── Controller/     # GetX controllers (API, cart, sell, rental, learn, settings, ...)
├── view/           # App screens (Shop, Sell, Rental, Learn, Cart, Orders, Settings, ...)
└── main.dart       # App entry point
```

## 🚀 Getting Started

```bash
git clone https://github.com/Jafarzhairy/Project1ForUniversity.git
cd Project1ForUniversity
flutter pub get
flutter run
```

> **Note:** The app needs the project backend to be running. Set its address in
> `lib/Components/URLFromBackEnd.dart`:
>
> ```dart
> final String urlForBack = "http://<your-backend-ip>:8000/api";
> ```

## 👨‍💻 My Role

**Flutter developer.** I was responsible for the full mobile client:

- Designing and building all the screens and reusable components
- Structuring the app with GetX controllers
- Connecting every screen to the REST API
- Real-time notifications, media uploads, and Google Sign-In
- Arabic/English localization and theme switching

---

<p align="center">Third-year university Project 2 · Grade: <b>97/100</b></p>
