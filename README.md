# inventory_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


# Small Business Inventory Lite

A professional, cross-platform **Inventory Management System** built with **Flutter**. This application is designed for small-scale entrepreneurs to track stock, calculate inventory valuation in real-time, and prevent overselling with a local-first, high-performance architecture.

---

## 🚀 Features

* **Real-Time Dashboard:** Instant calculation of total inventory value and product counts.
* **Offline Persistence:** Uses **Hive NoSQL** with custom Binary Serialization (TypeAdapters) for blazing-fast data storage.
* **Business Logic:** Built-in validation to prevent negative stock and automatic "Low Stock" alerts (threshold < 5).
* **Search & Filter:** Case-insensitive real-time filtering of product catalogs.
* **Material 3 UI:** Adaptive design supporting both **Light** and **Dark** modes.
* **Cross-Platform:** Runs seamlessly on Android, iOS, and Web.

---

## 🛠️ Tech Stack

* **Framework:** Flutter (Dart)
* **State Management:** Provider (MVVM Architecture)
* **Database:** Hive (NoSQL)
* **Design:** Material 3

---

## 📥 Getting Started

Follow these steps to get the project running on your local machine.

### Prerequisites
* [Flutter SDK](https://docs.flutter.dev/get-started/install) (latest version recommended)
* [Dart SDK](https://dart.dev/get-started/sdk)
* An Editor (VS Code or Android Studio)

### Installation & Setup

1.  **Clone the Repository:**
    ```bash
    git clone https://github.com/your-username/small-business-inventory-lite.git
    cd small-business-inventory-lite
    ```

2.  **Install Dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Generate Database Adapters:**
    Since this project uses Hive TypeAdapters, run the build runner to generate necessary binary mapping code:
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```

4.  **Connect a Device:**
    * Start an Android Emulator or iOS Simulator.
    * Or, plug in a physical device via USB.

5.  **Run the App:**
  
    flutter run
 

📂 Project Structure

lib/
├── models/         # Data structures & Hive TypeAdapters
├── providers/      # Business logic & State Management (InventoryProvider)
├── screens/        # UI Views (Dashboard, Inventory List, Sales Entry)
├── widgets/        # Reusable UI components
└── main.dart       # App entry point & Hive initialization


