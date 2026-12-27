<div align="center">
  <img src="./assets/repo-banner.svg" alt="Mix Cafe App Banner" width="100%" />
  <br /><br />
  <img src="assets/images/1fnuh-removebg-preview.png" width="180" alt="Mix Cafe App Logo" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/images/mix_cafe_admin_icon.png" width="160" alt="Mix Cafe Admin Logo" />
</div>

# Mix Cafe App

**Mix Cafe App** is a full-featured, dual-role Flutter application for **cafe customers and store administrators**, powered by **BLoC / Hydrated BLoC** state management and **Firebase** (Authentication, Cloud Firestore, Cloud Messaging, and Google Sign-In).

---

## Architecture Overview

```mermaid
flowchart LR
    UI["Presentation (30 Screens)<br/>Customer & Admin Flows"] --> Cubits["BLoC / Cubits<br/>HydratedBloc · Locale · Theme"]
    Cubits --> Services["Firebase & Local Services<br/>Auth · Firestore · FCM · Prefs"]
    Services --> Cloud[("Cloud Firestore<br/>Products · Offers · Orders · Users")]
```

---

## Implemented Features

### Authentication & Role Routing
- **Role Selection & Onboarding:** Dedicated `OnBoardingScreen`, `SelectUserRoleScreen`, and `SplashScreen`.
- **Customer Auth:** Email/password sign-up, login, password recovery, and Google Sign-In (`google_sign_in`).
- **Admin Auth:** Dedicated `AdminLoginScreen` routing to the administrative dashboard.
- **Persistent Preferences:** Theme, locale (`en` / `ar`), and cart/session state via `hydrated_bloc` and `shared_preferences`.

### Customer Experience (14 Screens)
- **Catalog & Discovery:** `CustomerHomeScreen`, `CustomerSeeAllProductsScreen`, `CustomerShowProductScreen` with ratings (`flutter_rating_bar`) and `carousel_slider` banners.
- **Promotions & Cart:** `OffersScreen`, `OfferDetailsScreen`, and `CustomerCartScreen` with slidable actions (`flutter_slidable`).
- **Orders & Profile:** `CustomerOrdersScreen`, `CustomerProfileScreen`, `ContactSupportScreen`, and `AboutMixCafeScreen`.

### Admin Dashboard (13 Screens)
- **Live Analytics:** `AnalyticsHomeScreen` with interactive charts (`fl_chart`) driven by `HomeAnalyticsCubit` and `ChartDistributionsAnalysisCubit`.
- **Catalog & Offers Management:** `CategoriesManagmentScreen`, `CategoryProductsScreen`, `AddProductInformationForm`, `OffersScreen`, `AddOfferScreen`, and `EditOfferScreen`.
- **Orders & Notifications:** `OrdersManagmentScreen`, `OrderDetailsScreen`, `NotificationsScreen`, and `AdminSettingsScreen`.

### Localization & Notifications
- Bilingual **English and Arabic** UI via `easy_localization` (`assets/lang/en.json`, `assets/lang/ar.json`).
- Real-time push notifications via `firebase_messaging`.

---

## Tech Stack

| Layer | Technologies |
| --- | --- |
| **Framework & SDK** | Flutter, Dart `^3.8.1` |
| **State Management** | `flutter_bloc`, `bloc`, `hydrated_bloc`, `equatable`, `rxdart` |
| **Backend & Auth** | `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_messaging`, `google_sign_in` |
| **Charts & UI** | `fl_chart`, `lottie`, `flutter_animate`, `shimmer`, `carousel_slider`, `flutter_slidable`, `dotted_border`, `smooth_page_indicator` |
| **Localization & Storage** | `easy_localization`, `intl`, `shared_preferences`, `image_picker` |

---

## Project Structure

```text
lib/
├── app_router.dart                 # Centralized route generation for Customer & Admin screens
├── firebase_options.dart           # Generated FlutterFire configuration
├── main.dart                       # EasyLocalization, Firebase, & MultiBlocProvider bootstrap
├── bussines_logic/cubits/
│   ├── admin/                      # Analytics, categories, offers, orders, settings, login cubits
│   ├── customer/                   # Home, cart, offers, orders, profile, auth cubits
│   ├── locale/                     # LocaleCubit (EN / AR)
│   ├── sharedPrefference/          # SharedPrefCubit
│   └── theme/                      # ThemeCubit
├── constants/                      # App assets, colors, theme, and generated image refs
├── controllers/                    # Shared UI/navigation controllers
├── data/                           # Models (ProductModel, OfferModel, etc.), helpers, Firestore services
└── presentation/screens/
    ├── admin/                      # 13 admin management & analytics screens
    ├── customers/                  # 14 customer shopping & order screens
    ├── on_boarding_screen.dart
    ├── select_user_role_screen.dart
    └── splash_screen.dart
```

---

## Screenshots

### Global Flows (8)

<details>
<summary>View Global Flows (8 Screens)</summary>

<div align="center">
  <table>
    <tr>
      <td align="center"><img src="screenshots/Global/Screenshot%202025-09-21%20212240.png" width="180" alt="Global Screenshot 1" /></td>
      <td align="center"><img src="screenshots/Global/Screenshot%202025-09-21%20212315.png" width="180" alt="Global Screenshot 2" /></td>
      <td align="center"><img src="screenshots/Global/Screenshot%202025-09-21%20212339.png" width="180" alt="Global Screenshot 3" /></td>
      <td align="center"><img src="screenshots/Global/Screenshot%202025-09-21%20212359.png" width="180" alt="Global Screenshot 4" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Global/Screenshot%202025-09-21%20212418.png" width="180" alt="Global Screenshot 5" /></td>
      <td align="center"><img src="screenshots/Global/Screenshot%202025-09-21%20212436.png" width="180" alt="Global Screenshot 6" /></td>
      <td align="center"><img src="screenshots/Global/Screenshot%202025-09-21%20212453.png" width="180" alt="Global Screenshot 7" /></td>
      <td align="center"><img src="screenshots/Global/Screenshot%202025-09-21%20212515.png" width="180" alt="Global Screenshot 8" /></td>
    </tr>
  </table>
</div>

</details>

### Admin Dashboard (16)

<details>
<summary>View Admin Dashboard (16 Screens)</summary>

<div align="center">
  <table>
    <tr>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20212531.png" width="180" alt="Admin Screenshot 1" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20212836.png" width="180" alt="Admin Screenshot 2" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20212904.png" width="180" alt="Admin Screenshot 3" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20212922.png" width="180" alt="Admin Screenshot 4" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20212954.png" width="180" alt="Admin Screenshot 5" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213040.png" width="180" alt="Admin Screenshot 6" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213104.png" width="180" alt="Admin Screenshot 7" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213131.png" width="180" alt="Admin Screenshot 8" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213152.png" width="180" alt="Admin Screenshot 9" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213216.png" width="180" alt="Admin Screenshot 10" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213236.png" width="180" alt="Admin Screenshot 11" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213254.png" width="180" alt="Admin Screenshot 12" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213311.png" width="180" alt="Admin Screenshot 13" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213331.png" width="180" alt="Admin Screenshot 14" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213358.png" width="180" alt="Admin Screenshot 15" /></td>
      <td align="center"><img src="screenshots/Admin/Screenshot%202025-09-21%20213421.png" width="180" alt="Admin Screenshot 16" /></td>
    </tr>
  </table>
</div>

</details>

### Customer Experience (15)

<details>
<summary>View Customer Experience (15 Screens)</summary>

<div align="center">
  <table>
    <tr>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20212550.png" width="180" alt="Customer Screenshot 1" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20212627.png" width="180" alt="Customer Screenshot 2" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20212648.png" width="180" alt="Customer Screenshot 3" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20213524.png" width="180" alt="Customer Screenshot 4" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215212.png" width="180" alt="Customer Screenshot 5" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215237.png" width="180" alt="Customer Screenshot 6" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215306.png" width="180" alt="Customer Screenshot 7" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215345.png" width="180" alt="Customer Screenshot 8" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215412.png" width="180" alt="Customer Screenshot 9" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215446.png" width="180" alt="Customer Screenshot 10" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215506.png" width="180" alt="Customer Screenshot 11" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215545.png" width="180" alt="Customer Screenshot 12" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215620.png" width="180" alt="Customer Screenshot 13" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215653.png" width="180" alt="Customer Screenshot 14" /></td>
      <td align="center"><img src="screenshots/Customer/Screenshot%202025-09-21%20215815.png" width="180" alt="Customer Screenshot 15" /></td>
      <td></td>
    </tr>
  </table>
</div>

</details>

---

## Getting Started

1. **Install dependencies**
   ```bash
   flutter pub get
   ```
2. **Configure Firebase**
   Ensure `lib/firebase_options.dart` and platform Firebase configs (`google-services.json` / `GoogleService-Info.plist`) match your Firebase project.
3. **Run the app**
   ```bash
   flutter run
   ```
4. **Verify static analysis & tests**
   ```bash
   flutter analyze
   flutter test
   ```

---

## Author

**Moatasem Nagy** — Mobile Software Engineer (Flutter · Dart · iOS & Android)  
[GitHub](https://github.com/Moatasem-Official) · [LinkedIn](https://www.linkedin.com/in/eng-moatasem-nagy/) · [moatasemnagy3@gmail.com](mailto:moatasemnagy3@gmail.com)
