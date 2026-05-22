# 🍽️ Recipe Finder App

A Flutter-based Android application that allows users to browse, explore, and save their favorite meals using a JSON Server API.

---

## 📱 Features

- **Onboarding Screen** – Simple introduction screens before entering the app
- **Home Screen** – Browse popular meals, random food suggestions, category cards, and area cards
- **Explore Screen** – Filter meals by category using chip filters
- **Meal Detail Screen** – View full meal information (ingredients, instructions, image, YouTube link)
- **Favourites Screen** – Save and view favourite meals locally using Room DB (Floor)
- **Bottom Navigation** – Navigate between Home, Explore, and Favourites

---

## 🏗️ Project Structure

```
lib/
├── main.dart                          # App entry point
├── core/
│   ├── constants.dart                 # API base URL and GUID header
│   ├── dio_client.dart                # Dio HTTP client configuration
│   └── router.dart                    # GoRouter navigation setup
├── data/
│   ├── models/
│   │   ├── meal.dart                  # Meal data model
│   │   └── category.dart              # Category data model
│   ├── remote/
│   │   ├── meal_api.dart              # API calls for meals
│   │   └── category_api.dart          # API calls for categories
│   └── local/
│       ├── app_database.dart          # Floor database definition
│       ├── app_database.g.dart        # Auto-generated Floor code
│       ├── favourite_meal.dart        # Local entity for favourites
│       └── meal_dao.dart              # Data Access Object for meals
├── providers/
│   ├── meal_provider.dart             # Riverpod providers for meals
│   ├── category_provider.dart         # Riverpod providers for categories
│   └── favourite_provider.dart        # Riverpod providers for favourites
└── ui/
    ├── onboarding/
    │   └── onboarding_screen.dart     # Onboarding/intro screen
    ├── home/
    │   └── home_screen.dart           # Home screen
    ├── explore/
    │   └── explore_screen.dart        # Explore/filter screen
    ├── meal_detail/
    │   └── meal_detail_screen.dart    # Meal detail screen
    ├── favourites/
    │   └── favourites_screen.dart     # Favourites screen
    └── widgets/
        ├── meal_card.dart             # Reusable meal card widget
        ├── category_chip.dart         # Reusable category chip widget
        └── bottom_nav.dart            # Bottom navigation bar
```

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| **Dart** | Programming language |
| **Flutter** | UI framework |
| **Riverpod** | State management |
| **Dio** | HTTP client for API calls |
| **Floor (Room)** | Local database for favourites |
| **GoRouter** | Navigation and routing |
| **Cached Network Image** | Efficient image loading |
| **Shimmer** | Loading skeleton animations |

---

## 🔌 API

This app uses a pre-configured JSON Server API.

**Base URL:** `https://meal-db-sandy.vercel.app`

**Required Header:**
```
X-DB-NAME: <your-unique-guid>
```

> Each student must use their own unique GUID generated from [guidgenerator.com](https://www.guidgenerator.com/) to have a dedicated database.

**Endpoints:**

| Endpoint | Description |
|---|---|
| `GET /meals` | Get all meals |
| `GET /meals?strCategory=Beef` | Filter meals by category |
| `GET /categories` | Get all categories |

---

## ⚙️ Setup & Installation

### Prerequisites
- Flutter SDK (3.x or higher)
- Dart SDK
- Android Studio or VS Code
- Android Emulator or physical Android device

### Steps

**1. Clone the repository**
```bash
git clone https://github.com/your-username/recipe_finder_app.git
cd recipe_finder_app
```

**2. Install dependencies**
```bash
flutter pub get
```

**3. Generate Floor database code**
```bash
dart run build_runner build --delete-conflicting-outputs
```

**4. Run the app**
```bash
flutter run
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter_riverpod: ^2.5.1
  dio: ^5.4.3
  cached_network_image: ^3.3.1
  floor: ^1.4.0
  sqflite: ^2.3.2
  go_router: ^13.2.0
  google_fonts: ^6.2.1
  shimmer: ^3.0.0

dev_dependencies:
  build_runner: ^2.4.8
  floor_generator: ^1.4.0
```

---

## 🗄️ Local Database

Favourites are stored locally using **Floor** (Flutter's equivalent of Android Room DB).

- **Entity:** `FavouriteMeal` – stores id, name, thumbnail, and category
- **DAO:** `MealDao` – provides insert, delete, and query operations
- **Database:** `AppDatabase` – Floor database with version 1

---

## 🧭 Navigation

The app uses **GoRouter** for navigation:

| Route | Screen |
|---|---|
| `/onboarding` | Onboarding Screen (initial route) |
| `/home` | Home Screen |
| `/explore` | Explore Screen |
| `/favourites` | Favourites Screen |
| `/meal/:id` | Meal Detail Screen |

---

## 📂 State Management

The app uses **Riverpod** for state management:

- `mealsProvider` – Fetches all meals from the API
- `randomMealProvider` – Gets a random meal suggestion
- `mealsByCategoryProvider` – Filters meals by category
- `categoriesProvider` – Fetches all categories
- `favouritesProvider` – Manages local favourite meals
- `FavouriteNotifier` – Handles toggle (add/remove) favourites

---

## 👨‍💻 Author

- **Name:** Noeurn Nimorl
- **Course:** Mobile Application Development  
- **Lab:** Lab 3 – Recipe Finder App

---

## 📄 License

This project is for educational purposes only.