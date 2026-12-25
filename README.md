Aqar Road (عقار رود) — Real Estate Mobile App

A comprehensive Real Estate mobile application built with Flutter using Feature-First Clean Architecture and Cubit / BLoC for state management. Developed collaboratively as part of a cross-functional Agile/Scrum team.

Key Features

• Authentication & Security: Login, registration, guest browsing mode, secure token storage, and automatic token refresh via Dio Interceptors.
• Property Discovery & Home: Featured listings, interactive map/location integration, and quick access to property categories.
• Advanced Search & Filtering: Real-time keyword search with debounce, multi-criteria filtering (property type, price range, city/area, sale/rent purpose), and dynamic sorting.
• Property Details & Management: Full property specifications, image galleries, add/edit property flows, and user property listings ("My Properties").
• Favorites & Appointments: Save favorite properties (with auth protection) and book property viewing appointments.
• Localization & Responsive UI: Full Arabic & English support (l10n) with responsive scaling across screen sizes (flutter_screenutil).

Tech Stack & Architecture

• Framework: Flutter & Dart
• Architecture: Feature-First Clean Architecture (Presentation, Domain, Data layers)
• State Management: flutter_bloc (Cubit)
• Networking: dio with custom DioClient and AppInterceptors
• Dependency Injection: get_it
• Localization: Flutter intl / l10n (Arabic & English)

Getting Started

1. Clone the repository:bash
git clone https://github.com/Mahmoud-ElAttar-developer/Aqar-Road-Flutter-App.git
Use code with caution.
2. Install dependencies:bash
flutter pub get
Use code with caution.
3. Run the app:bash
flutter run
Use code with caution.
