<div align="center">

<br>

<table>
<tr>
<td align="center" bgcolor="#F3E8D3">

<br>

<img src="assets/images/Gemini_Generated_Image_l6pj6kl6pj6kl6pj-removebg-preview.png"
     width="300"
     alt="Mix Cafe App Logo"/>

<br><br>

</td>
</tr>
</table>

<br>

# Mix Cafe App ☕️

### Flutter Café Application

A modern Flutter application built to provide a complete digital experience for **café customers and administrators**.

The application offers a dedicated **customer experience** for exploring the café, browsing products, interacting with available services, and receiving notifications, alongside an **administrative experience** for managing and monitoring application data.

Built with **Flutter and Dart**, the project uses **BLoC / Cubit** for state management and **Firebase** services for authentication, cloud data, and push notifications.

<br>

**Flutter** • **Dart** • **BLoC / Cubit** • **Firebase** • **Cloud Firestore**

<br>

</div>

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

| Category             | Technologies                          |
| -------------------- | ------------------------------------- |
| Framework            | Flutter                               |
| Language             | Dart                                  |
| State Management     | BLoC / Cubit                          |
| State Persistence    | Hydrated BLoC                         |
| Authentication       | Firebase Authentication               |
| Social Login         | Google Sign-In                        |
| Database             | Cloud Firestore                       |
| Notifications        | Firebase Cloud Messaging              |
| Charts               | fl_chart                              |
| Localization         | easy_localization                     |
| Local Storage        | Shared Preferences                    |
| Reactive Programming | RxDart                                |
| UI / Animations      | Flutter Animate, Lottie               |
| Image Handling       | Image Picker                          |
| Responsive Testing   | Device Preview                        |
| UI Components        | Carousel Slider, Rating Bar, Slidable |
| Icons & Typography   | Font Awesome, Iconly, Google Fonts    |
| Version Control      | Git / GitHub                          |

---

## 🏗️ Project Architecture

The application follows a structured Flutter architecture that separates the presentation, business logic, and data responsibilities.

```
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
```

---

## 📸 Screenshots

### 🌐 Global

<p align="center">
  <img src="screenshots/Global/Screenshot%202025-09-21%20212240.png" width="250" alt="Global Screenshot 1"/>
  <img src="screenshots/Global/Screenshot%202025-09-21%20212315.png" width="250" alt="Global Screenshot 2"/>
  <img src="screenshots/Global/Screenshot%202025-09-21%20212339.png" width="250" alt="Global Screenshot 3"/>
</p>

<p align="center">
  <img src="screenshots/Global/Screenshot%202025-09-21%20212359.png" width="250" alt="Global Screenshot 4"/>
  <img src="screenshots/Global/Screenshot%202025-09-21%20212418.png" width="250" alt="Global Screenshot 5"/>
  <img src="screenshots/Global/Screenshot%202025-09-21%20212436.png" width="250" alt="Global Screenshot 6"/>
</p>

<p align="center">
  <img src="screenshots/Global/Screenshot%202025-09-21%20212453.png" width="250" alt="Global Screenshot 7"/>
  <img src="screenshots/Global/Screenshot%202025-09-21%20212515.png" width="250" alt="Global Screenshot 8"/>
</p>

### 👨‍💼 Admin

<p align="center">
  <img src="screenshots/Admin/Screenshot%202025-09-21%20212531.png" width="250" alt="Admin Screenshot 1"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20212836.png" width="250" alt="Admin Screenshot 2"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20212904.png" width="250" alt="Admin Screenshot 3"/>
</p>

<p align="center">
  <img src="screenshots/Admin/Screenshot%202025-09-21%20212922.png" width="250" alt="Admin Screenshot 4"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20212954.png" width="250" alt="Admin Screenshot 5"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213040.png" width="250" alt="Admin Screenshot 6"/>
</p>

<p align="center">
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213104.png" width="250" alt="Admin Screenshot 7"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213131.png" width="250" alt="Admin Screenshot 8"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213152.png" width="250" alt="Admin Screenshot 9"/>
</p>

<p align="center">
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213216.png" width="250" alt="Admin Screenshot 10"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213236.png" width="250" alt="Admin Screenshot 11"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213254.png" width="250" alt="Admin Screenshot 12"/>
</p>

<p align="center">
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213311.png" width="250" alt="Admin Screenshot 13"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213331.png" width="250" alt="Admin Screenshot 14"/>
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213358.png" width="250" alt="Admin Screenshot 15"/>
</p>

<p align="center">
  <img src="screenshots/Admin/Screenshot%202025-09-21%20213421.png" width="250" alt="Admin Screenshot 16"/>
</p>

### ☕ Customer

<p align="center">
  <img src="screenshots/Customer/Screenshot%202025-09-21%20212550.png" width="250" alt="Customer Screenshot 1"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20212627.png" width="250" alt="Customer Screenshot 2"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20212648.png" width="250" alt="Customer Screenshot 3"/>
</p>

<p align="center">
  <img src="screenshots/Customer/Screenshot%202025-09-21%20213524.png" width="250" alt="Customer Screenshot 4"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215212.png" width="250" alt="Customer Screenshot 5"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215237.png" width="250" alt="Customer Screenshot 6"/>
</p>

<p align="center">
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215306.png" width="250" alt="Customer Screenshot 7"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215345.png" width="250" alt="Customer Screenshot 8"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215412.png" width="250" alt="Customer Screenshot 9"/>
</p>

<p align="center">
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215446.png" width="250" alt="Customer Screenshot 10"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215506.png" width="250" alt="Customer Screenshot 11"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215545.png" width="250" alt="Customer Screenshot 12"/>
</p>

<p align="center">
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215620.png" width="250" alt="Customer Screenshot 13"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215653.png" width="250" alt="Customer Screenshot 14"/>
  <img src="screenshots/Customer/Screenshot%202025-09-21%20215815.png" width="250" alt="Customer Screenshot 15"/>
</p>

---

## 🚀 Getting Started

### Prerequisites

Make sure the following are installed:

- Flutter SDK
- Dart SDK
- Android Studio or another Flutter-compatible IDE
- Git
- A configured Firebase project

Check your Flutter installation with:

```bash
flutter doctor
```

### 📥 Installation

Clone the repository:

```bash
git clone https://github.com/your-username/mix-cafe-app.git
```

Navigate to the project directory:

```bash
cd mix-cafe-app
```

Install the dependencies:

```bash
flutter pub get
```

---

## 🔥 Firebase Configuration

This project uses Firebase services for authentication, database management, and push notifications.

The Firebase configuration includes:

- Firebase Authentication
- Cloud Firestore
- Firebase Cloud Messaging
- Google Sign-In

Before running the application, configure Firebase for your target platforms.

For FlutterFire projects, make sure the required Firebase configuration files are correctly generated and configured.

> **Note:** Do not commit private credentials, API keys, service-account files, or other sensitive Firebase configuration to a public repository unless they are intended to be public.

---

## ▶️ Running the Application

Run the application using:

```bash
flutter run
```

For a specific device:

```bash
flutter devices
```

Then:

```bash
flutter run -d <device-id>
```

---

## 📦 Build

### Android

Build an APK:

```bash
flutter build apk --release
```

Build an App Bundle:

```bash
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

> iOS builds require macOS with Xcode properly configured.

---

## 🧪 Development & Testing

The project can be tested on different screen sizes and device configurations using **Device Preview**.

Before creating a release build, it is recommended to run:

```bash
flutter analyze
```

and:

```bash
flutter test
```

---

## 📂 Main Project Modules

| Module                  | Responsibility                                |
| ----------------------- | --------------------------------------------- |
| `business_logic/`       | Application state management using Cubits     |
| `constants/`            | Application constants and shared values       |
| `controllers/`          | Application-level controllers                 |
| `data/`                 | Models, services, and data-related operations |
| `presentation/`         | Screens and reusable UI components            |
| `app_router.dart`       | Application navigation and routing            |
| `firebase_options.dart` | Firebase platform configuration               |
| `main.dart`             | Application entry point                       |

---

## 🌐 Supported Platforms

The project is structured for Flutter multi-platform development.

- Android
- iOS
- Web
- Other Flutter-supported platforms depending on project configuration

---

## 🔒 Security Considerations

The application relies on Firebase Authentication and Firestore security rules to protect user data and control access to application resources.

Administrative functionality should be restricted using appropriate authentication and authorization rules.

Sensitive credentials and private configuration files should not be committed to version control.

---

## 📌 Project Status

**Status:** Completed / Portfolio Project

The project demonstrates practical experience with Flutter application development, Firebase integration, state management, responsive UI, authentication, notifications, and cloud-based data handling.

---

## 👨‍💻 Author

**Moatasem Nagy Helal**  
Flutter Developer | Mobile Application Developer

---
