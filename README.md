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

* Customer registration and login
* Admin authentication
* Password recovery
* Google Sign-In
* Role-based application experience
* Persistent authentication state

### ☕ Customer Experience

* Home and navigation system
* Restaurant content and menu presentation
* Interactive UI components
* Product/category browsing
* Ratings and visual content
* Responsive layouts

### 👨‍💼 Administration

* Dedicated administrative experience
* Cloud-based data management
* User and restaurant-related data handling

### 🔔 Notifications

* Firebase Cloud Messaging (FCM)
* Real-time notification support

### 📊 Data Visualization

* Interactive charts using `fl_chart`
* Visual presentation of application data

### 🌍 Localization

* Multi-language support using `easy_localization`
* Arabic-friendly UI support
* Custom Arabic and English fonts

---

## 🛠️ Tech Stack

| Category                       | Technologies                          |
| ------------------------------ | ------------------------------------- |
| **Framework**                  | Flutter                               |
| **Language**                   | Dart                                  |
| **State Management**           | BLoC / Cubit                          |
| **Advanced State Persistence** | Hydrated BLoC                         |
| **Authentication**             | Firebase Authentication               |
| **Social Login**               | Google Sign-In                        |
| **Database**                   | Cloud Firestore                       |
| **Notifications**              | Firebase Cloud Messaging              |
| **Charts**                     | fl_chart                              |
| **Localization**               | easy_localization                     |
| **Local Storage**              | Shared Preferences                    |
| **Reactive Programming**       | RxDart                                |
| **UI / Animations**            | Flutter Animate, Lottie               |
| **Image Handling**             | Image Picker                          |
| **Responsive Testing**         | Device Preview                        |
| **UI Components**              | Carousel Slider, Rating Bar, Slidable |
| **Icons & Typography**         | Font Awesome, Iconly, Google Fonts    |
| **Version Control**            | Git / GitHub                          |

---

## 🏗️ State Management

The application uses **BLoC** for predictable state management and separation between UI and business logic.

`Hydrated BLoC` is also used to persist selected application states across application restarts.

```text
UI
 │
 ▼
Bloc / Cubit
 │
 ▼
Business Logic
 │
 ▼
Firebase Services
 ├── Firebase Authentication
 ├── Cloud Firestore
 └── Firebase Cloud Messaging
```

---

## 🔥 Firebase Integration

Firebase is an important part of the application backend.

### Firebase Authentication

Used for:

* User registration
* Login
* Authentication state
* Password recovery
* Google authentication

### Cloud Firestore

Used for cloud-based application data and restaurant-related information.

### Firebase Cloud Messaging

Used to support push notifications and real-time user alerts.

---

## 🌍 Localization

The application supports localization using `easy_localization`.

Custom fonts are included for multilingual UI support:

* **Noto Sans**
* **Cairo**

---

## 📂 Project Resources

The project contains dedicated resources for:

```text
assets/
├── images/
├── animations/
├── icons/
├── lang/
└── fonts/
```

The application also uses generated asset references to simplify access to image resources.

---

## ⚙️ Getting Started

### Prerequisites

* Flutter SDK
* Dart SDK compatible with the project's environment
* Android Studio / VS Code
* Firebase configuration for the target platform

### Installation

```bash
git clone <repository-url>

cd Mix_Cafe_App

flutter pub get
```

### Run the Application

```bash
flutter run
```

---

## 📸 Screenshots

> Add selected screenshots of the Customer and Admin experiences here.

### Customer App

<p align="center">
  <!-- Add selected customer screenshots -->
</p>

### Admin App

<p align="center">
  <!-- Add selected admin screenshots -->
</p>

---

## 🎯 Project Focus

This project demonstrates practical Flutter development using:

* BLoC-based state management
* Firebase authentication and cloud services
* Persistent application state
* Push notifications
* Google authentication
* Localization
* Responsive UI
* Animations and modern Flutter UI components
* Cloud-based restaurant data

---

<div align="center">

### Built with Flutter ☕️

</div>
