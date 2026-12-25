# 🏢 Aqar Road (عقار رود) - Real Estate Mobile Application

A comprehensive, full-featured real estate mobile application built with **Flutter** using **Feature-First Clean Architecture** and **Cubit / BLoC**, developed collaboratively as part of an Agile/Scrum team for seamless property discovery, filtering, and management.

## ✨ Key Features

* **Authentication & Guest Access:** Complete login, registration, and guest browsing flows with secure token storage and automatic token refresh using `Dio` interceptors.
* **Advanced Search & Multi-Criteria Filtering:** Real-time keyword search with debounce (`Timer`), dynamic property type filtering (`PropertyTypes` API), price range bounds, city/area filtering, and multi-option sorting.
* **Property Discovery & Interactive Details:** Featured property listings, full property specification views, image galleries, and location integration.
* **Property Management (CRUD):** Add new property listings, edit existing properties, and manage personal listings via the **My Properties** dashboard.
* **Favorites & Viewing Appointments:** Save and manage favorite properties (`FavoritesCubit`) and schedule property viewing appointments with calendar integration.
* **Bilingual & Responsive UI:** Full Arabic and English localization (`flutter_localizations` / `l10n`) paired with responsive screen adaptation (`flutter_screenutil`).

## 🛠 Tech Stack

* **Frontend:** Flutter, Dart, `flutter_bloc` (Cubit), `flutter_screenutil`
* **Architecture & DI:** Feature-First Clean Architecture, `get_it`
* **Networking & Storage:** `dio`, RESTful API integration, `shared_preferences` / Secure Token Storage
* **Localization:** Flutter `intl` & `l10n` (Arabic & English)

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com
cd Aqar-Road-Flutter-App
```

### 2. Install Dependencies & Run

```bash
flutter pub get
flutter run
```

*(Note: Ensure your device has an active internet connection to fetch live property listings and property types from the backend API).*

## 👨‍💻 Author

**Mahmoud ElAttar**  
[GitHub Profile](https://github.com)
