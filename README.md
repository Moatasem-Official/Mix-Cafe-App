# Mix Cafe App ☕️

**Mix Cafe App** is a Flutter-based restaurant management application designed to provide dedicated experiences for **customers and administrators**.

The application focuses on authentication, restaurant browsing, user interaction, notifications, data management, and responsive UI across multiple platforms.

---

## 📱 Overview

Mix Cafe App provides a modern Flutter experience for managing and interacting with a café system.

The application includes separate user experiences for **Customers** and **Administrators**, with Firebase services powering authentication, cloud data, and notifications.

---

## ✨ Features

### 👤 Authentication & Accounts

- Customer registration and login
- Admin authentication
- Password recovery
- Google Sign-In
- Role-based application experience
- Persistent authentication state

### ☕ Customer Experience

- Home and navigation system
- Restaurant content and menu presentation
- Interactive UI components
- Product and category browsing
- Ratings and visual content
- Responsive layouts

### 👨‍💼 Administration

- Dedicated administrative experience
- Cloud-based data management
- User and restaurant-related data handling

### 🔔 Notifications

- Firebase Cloud Messaging (FCM)
- Push notification support
- Real-time notification delivery

### 📊 Data Visualization

- Interactive charts using `fl_chart`
- Visual presentation of application data

### 🌍 Localization

- Multi-language support using `easy_localization`
- Arabic-friendly UI support
- Custom Arabic and English fonts

---

## 🛠️ Tech Stack

| Category | Technologies |
|---|---|
| **Framework** | Flutter |
| **Language** | Dart |
| **State Management** | BLoC / Cubit |
| **State Persistence** | Hydrated BLoC |
| **Authentication** | Firebase Authentication |
| **Social Login** | Google Sign-In |
| **Database** | Cloud Firestore |
| **Notifications** | Firebase Cloud Messaging |
| **Charts** | fl_chart |
| **Localization** | easy_localization |
| **Local Storage** | Shared Preferences |
| **Reactive Programming** | RxDart |
| **UI / Animations** | Flutter Animate, Lottie |
| **Image Handling** | Image Picker |
| **Responsive Testing** | Device Preview |
| **UI Components** | Carousel Slider, Rating Bar, Slidable |
| **Icons & Typography** | Font Awesome, Iconly, Google Fonts |
| **Version Control** | Git / GitHub |

---

## 🏗️ Project Architecture

The application follows a structured Flutter architecture that separates the **presentation**, **business logic**, and **data** responsibilities.

```text
lib/
├── business_logic/
│   └── cubits/
│       ├── admin/
│       ├── customer/
│       ├── locale/
│       ├── sharedPrefference/
│       └── theme/
│
├── constants/
│
├── controllers/
│
├── data/
│   ├── helpers/
│   ├── model/
│   └── services/
│
├── presentation/
│   ├── screens/
│   └── widgets/
│
├── app_router.dart
├── firebase_options.dart
└── main.dart
