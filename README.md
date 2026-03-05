# Room Booking Application 🏨

A modern, responsive Room Booking Mobile Application built with Flutter, demonstrating clean architecture, BLoC state management, and local data persistence using Hive.

## 🌟 Features

* **Authentication (Mock)**: Simple login flow.
* **Dashboard**: View a list of available rooms with their prices and ratings.
* **Search**: Filter rooms instantly by title or description.
* **Room Details**: Comprehensive view of room amenities, capacity, and description.
* **Date Selection**: Pick check-in and check-out dates for booking.
* **Booking Validation**: Prevents double-booking of rooms for overlapping dates.
* **Booking Confirmation**: Provides a receipt summary of the transaction.
* **My Bookings**: View past and upcoming reservations with the ability to cancel.

## 🛠 Tech Stack

* **Framework**: Flutter (SDK ^3.5.0)
* **Language**: Dart
* **State Management**: flutter_bloc (BLoC Pattern)
* **Local Storage**: hive & hive_flutter (NoSQL database)
* **Date Formatting**: intl
* **Unique IDs**: uuid
* **Equality**: equatable

## 🚀 Setup Instructions

1. **Clone the repository:**
   ```bash
   git clone <https://github.com/sandeeptale/room_booking.git>
   cd room_book
   ```

2. **Install Dependencies:**
   Ensure you have Flutter installed, then run:
   ```bash
   flutter pub get
   ```

3. **Generate Hive Adapters:**
   Since this project uses Hive, you must generate the data model adapters:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the App:**
   ```bash
   flutter run
   ```

## 🧪 Demo Credentials

To test the application, use the following credentials on the Login Screen:
* **Email:** `demo@room.com`
* **Password:** `123456`


## 📱UI

The application implements a custom theme with:
* Clean Material 3 design principles
* Custom loading indicators
* Informative empty states
* Responsive card layouts matching modern UI standards.

## 📁 Folder Structure

```
lib/
├── core/               # Constants, Strings, Theme, Router
├── data/               # Models, Hive generated files, Repositories
├── features/           # App Features (Auth, Dashboard, Booking, etc.)
│   └── feature_name/
│       ├── bloc/       # State Management (Events, States, Bloc)
│       └── screens/    # UI Views
├── widgets/            # Reusable App-wide Components
├── app.dart            # MultiBlocProvider Configuration
└── main.dart           # App Entry Point & Initialization
```
