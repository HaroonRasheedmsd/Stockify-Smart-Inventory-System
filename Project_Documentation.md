# Smart Inventory Management System (Stockify)
**A 5th Semester Mobile Application Development Project**
**Developed by:** Haroon & Arif

---

## 1. Introduction
"Stockify" is a comprehensive, offline-first mobile application designed to help small and medium businesses manage their stock, track sales, and handle supplier restocks efficiently. We built this project to demonstrate our understanding of mobile UI design, local data persistence, state management, and relational databases.

This document explains exactly how we built this project from scratch, what technologies we used, and how everything connects together. It is written simply so that even a beginner can understand our thought process.

---

## 2. Technologies Used & Why We Chose Them

To build this application, we carefully selected a modern technology stack:

1. **Flutter (Framework):**
   - **What it is:** A UI toolkit by Google for building natively compiled applications for mobile, web, and desktop from a single codebase.
   - **Why we used it:** It allowed us to build an Android app incredibly fast. Flutter's widget-based system makes it easy to create beautiful, responsive user interfaces.

2. **Dart (Programming Language):**
   - **What it is:** The programming language used to write Flutter apps.
   - **Why we used it:** It is deeply integrated with Flutter, supports Object-Oriented Programming (OOP), and is great for building fast apps.

3. **SQLite (Local Database):**
   - **What it is:** A lightweight, relational database management system. We used the `sqflite` package to interact with it.
   - **Why we used it:** We needed the app to work 100% offline. SQLite stores data directly on the user's phone. It also allowed us to write complex SQL queries to generate reports (like total profit, daily sales).

4. **Provider (State Management):**
   - **What it is:** A package that helps manage the state (the current data) of the app and updates the UI automatically when the data changes.
   - **Why we used it:** If a product is sold, the inventory count needs to update immediately on the Dashboard without restarting the app. Provider makes this "reactive" updating very easy and keeps our code clean.

---

## 3. Project Folder Structure
We organized our code cleanly using the MVC (Model-View-Controller) pattern to make it easy to maintain. Inside the `lib/` folder, you will find:

- **`models/`**: These files define the shape of our data. For example, `product.dart` tells the app that a Product must have an ID, Name, Price, and Quantity.
- **`database/`**: Contains `db_helper.dart`. This is the core engine of our app that talks to SQLite. It creates tables and runs SQL queries (INSERT, SELECT, UPDATE, DELETE).
- **`providers/`**: These act as the "Controllers". They fetch data from the database and hold it in memory. If the data changes, they tell the UI to rebuild.
- **`screens/`**: The visual pages the user sees (Views). We split these into folders like `auth/`, `dashboard/`, `products/`, and `sales/`.
- **`widgets/`**: Reusable UI components. Instead of writing the code for a button 10 times, we write it once in `custom_button.dart` and reuse it everywhere.

---

## 4. Database Design (SQLite)
Since this is an inventory system, data is highly connected. We designed 7 relational tables:

1. **`products`**: Stores item details, barcodes, and current stock quantities.
2. **`customers`**: Stores details of the people we sell to.
3. **`suppliers`**: Stores details of the vendors we buy stock from.
4. **`sales`**: A "Header" table for a customer checkout (Date, Total Price, Tax).
5. **`sale_items`**: A "Line-Item" table linking specific products to a specific sale.
6. **`purchases`**: Tracks restock orders made to suppliers.
7. **`inventory_transactions`**: A master log that records every single time stock goes "IN" or "OUT". 

---

## 5. Step-by-Step Implementation Guide
Here is exactly how we built this project from Day 1 to finish.

### Step 1: Setting up the Skeleton
First, we ran `flutter create stockify` to generate a blank project. We cleared out the default counter app and set up our folders (`models`, `screens`, `database`). We designed the app theme (colors, fonts) in `theme_constants.dart` so the app looks premium and consistent.

### Step 2: Designing the Database Core
We couldn't build screens without data. So, we wrote `db_helper.dart`. 
We wrote SQL `CREATE TABLE` statements for all 7 tables. We also wrote "CRUD" (Create, Read, Update, Delete) methods. For example, we wrote `insertProduct()` which takes a Dart Object, converts it to a Map, and saves it to the SQLite `products` table.
*Note: We used "Transactions" during sales so that if the app crashes while saving a receipt, it rolls back and doesn't break the database.*

### Step 3: Creating the Models
We created classes like `Product` and `Customer`. We added `toMap()` and `fromMap()` functions inside them. 
*Why?* Because Dart works with Objects, but SQLite works with Maps (Dictionaries). These models translate the data back and forth.

### Step 4: Adding State Management (Provider)
We didn't want the UI to talk directly to the database. Instead, we created files like `product_provider.dart`. 
When the app starts, the Provider says: "Hey Database, give me all products." It saves them in a List. Then, it uses `notifyListeners()` to tell the UI: "I have the data, you can draw the screen now."

### Step 5: Building the Screens (UI)
With the data layer complete, we built the visual pages using Flutter widgets:
- **Login Screen:** A simple mock authentication screen (`admin` / `admin123`).
- **Dashboard:** We used grid layouts and custom cards to show total stock and low stock alerts. It pulls summary numbers by calling SQL aggregate functions (`SELECT SUM()`).
- **POS (Point of Sale):** We created a cart system. The user selects a customer, adds products to the cart, and clicks "Checkout". This fires a complex database operation that saves the sale, deducts the stock, and logs the history.
- **Lists & Forms:** We built screens with `ListView.builder` to show lists of products and customers. We used `TextFormField` to let the user add or edit records.

### Step 6: Testing and Polishing
We added fake "seed" data in the database so that when the app installs, it already has products and sales. This makes it easy to present to our professors. We fixed bugs, handled null values, and compiled the final Android APK.

---

## 6. How it Runs (The User Flow)
If you are a beginner opening the app, here is how the magic happens:

1. **Launch:** `main.dart` runs. It loads all the Providers in the background and opens the `DatabaseHelper`.
2. **Login:** The user types their credentials. If correct, the `AuthProvider` grants access.
3. **Dashboard Load:** The `DashboardScreen` asks the providers for numbers (e.g., "How many sales today?"). The providers ask SQLite. SQLite runs the query, returns the number, and the screen displays it.
4. **Making a Sale:** When the user makes a sale, the `CartScreen` tells `DatabaseHelper` to deduct the stock. Because of `ChangeNotifier`, the Dashboard instantly updates its stock count automatically.

---

## 7. How to Run This Project on a PC
To test or compile this code yourself:
1. Install **Flutter SDK** and **Android Studio**.
2. Open the project folder in VS Code or Android Studio.
3. Open a terminal and run `flutter pub get` to download dependencies (like sqflite, provider).
4. Connect an Android phone via USB (with USB Debugging enabled) or start an Android Emulator.
5. Run the command: `flutter run`
6. To build the final installable APK for mobile, run: `flutter build apk`

**End of Document**
