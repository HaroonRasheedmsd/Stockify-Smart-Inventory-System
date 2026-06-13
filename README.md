# Stockify - Smart Inventory System

Stockify is a robust, offline-first Flutter application designed for modern inventory and customer management. Built with performance and reliability in mind, Stockify leverages local SQLite data persistence and real-time state management to provide a seamless user experience for small-to-medium businesses.

## Features
- **Local Data Persistence**: Powered by SQLite (`sqflite`), ensuring the app functions 100% offline without any network dependency.
- **Product Management**: Full CRUD operations for inventory items, including categorization and pricing algorithms.
- **Customer Directory**: Maintain detailed profiles and contact information for your client base.
- **Real-Time Analytics Dashboard**: Instantly aggregated statistics including total inventory count and active customers.
- **Automated Low Stock Alerts**: The dashboard actively monitors the database to alert managers when any product's stock drops below safe thresholds.
- **Dynamic Theming**: Integrated Light and Dark mode toggles saved via `shared_preferences`.

## Technologies Used
- **Framework**: Flutter / Dart
- **Database**: SQLite (via `sqflite` package)
- **State Management**: `provider` (MultiProvider architecture)
- **Routing**: Standard Material Page Route

## Architecture Overview
Stockify uses a clean, decoupled architecture:
1. **UI Layer (`/screens` & `/widgets`)**: Displays data and triggers events. Separated by feature (auth, products, customers, dashboard).
2. **State Management Layer (`/providers`)**: `ChangeNotifier` classes that handle business logic, cache data in memory to reduce DB reads, and notify the UI of state changes.
3. **Data Layer (`/database` & `/models`)**: A singleton `DatabaseHelper` executes raw SQL queries and maps the results to strongly-typed Dart Models.

## Folder Structure
```
lib/
├── database/        # SQLite singleton and configuration
├── models/          # Strongly-typed Dart classes (Product, Customer)
├── providers/       # State management and business logic
├── screens/         # UI feature modules (Auth, Dashboard, Products, Customers)
├── utils/           # Theme constants and generic utilities
├── widgets/         # Reusable custom UI components (Buttons, TextFields)
└── main.dart        # Entry point and MultiProvider setup
```

## Installation Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/YourUsername/Stockify-Smart-Inventory-System.git
   ```

2. **Install Dependencies**
   ```bash
   cd stockify
   flutter pub get
   ```

3. **Run the Application**
   ```bash
   flutter run
   ```
   *(Note: The app is pre-configured with mock seed data for demonstration purposes upon first launch).*

## Screens Included
- **Splash & Login Screen**: Mock authentication flow securing the entry point.
- **Dashboard**: Central hub for analytics and low-stock alerts.
- **Product Catalog**: Paginated list of all inventory.
- **Product Details & Forms**: Interfaces to view exact warehouse specifications and update records.
- **Customer Directory**: Organized list of client profiles.

## Future Enhancements
- Integration with an online backend (e.g., Firebase or Supabase) for multi-device sync.
- Barcode scanning integration for rapid product entry.
- Exporting inventory reports to PDF and Excel.
- Point of Sale (POS) and invoicing capabilities.

## Author Information
Developed as a complete software engineering project focusing on relational database design, state management, and responsive UI architecture.
