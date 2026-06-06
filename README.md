# Recipe App - Flutter Project

A beautiful and feature-rich Flutter recipe application that displays recipes from a REST API with detailed information, animations, and a clean feature-based architecture.

## 🎯 Features

- ✨ **Recipe Listing**: Browse a collection of recipes with beautiful cards
- 🔍 **Recipe Details**: View comprehensive recipe information including ingredients and step-by-step instructions
- 🎨 **Animations**: 
  - Implicit animations (scale, fade) on recipe cards
  - Explicit animations for page transitions
  - Smooth loading states with shimmer effects
- 🌐 **REST API Integration**: Fetches data from DummyJSON API using Dio package
- 📱 **Responsive Design**: Works seamlessly on different screen sizes
- 🏗️ **Feature-Based Architecture**: Clean, scalable, and maintainable code structure
- 🔄 **State Management**: Uses Riverpod for efficient state management
- 🎯 **Error Handling**: Comprehensive error handling with retry functionality

## 📋 Architecture

The project follows a **Feature-Based Architecture** pattern:

```
lib/
├── core/
│   ├── constants/
│   │   └── api_constants.dart
│   └── theme/
│       └── app_theme.dart
├── features/
│   └── recipes/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── recipe_remote_datasource.dart
│       │   ├── models/
│       │   │   └── recipe_model.dart
│       │   └── repositories/
│       │       └── recipe_repository.dart
│       ├── domain/
│       │   └── usecases/
│       │       └── recipe_usecases.dart
│       └── presentation/
│           ├── pages/
│           │   ├── recipes_list_page.dart
│           │   └── recipe_detail_page.dart
│           ├── providers/
│           │   └── recipe_provider.dart
│           └── widgets/
│               └── recipe_card.dart
└── main.dart
```

### Architecture Layers:

1. **Data Layer**: Handles API calls and data models
   - `RecipeRemoteDataSource`: API communication via Dio
   - `RecipeRepository`: Data access abstraction
   - `RecipeModel`: JSON serializable models

2. **Domain Layer**: Business logic
   - `UseCases`: Business logic operations (GetRecipesUseCase, GetRecipeDetailUseCase)

3. **Presentation Layer**: UI and state management
   - `Pages`: Screen layouts
   - `Providers`: Riverpod state management
   - `Widgets`: Reusable UI components

## 🚀 Getting Started

### Prerequisites
- Flutter 3.0+
- Dart 3.0+

### Installation

1. **Clone the repository** (or extract the project)
```bash
cd recipe_app
```

2. **Get dependencies**
```bash
flutter pub get
```

3. **Generate model files**
```bash
flutter pub run build_runner build
```

4. **Run the app**
```bash
flutter run
```

## 📦 Dependencies

- **dio**: HTTP client for API communication
- **flutter_riverpod**: State management
- **json_annotation & json_serializable**: JSON serialization
- **cached_network_image**: Image caching and loading
- **google_fonts**: Beautiful typography
- **flutter_staggered_grid_view**: Masonry grid layout
- **shimmer**: Loading skeleton screens
- **lottie**: Animation library (ready for Lottie animations)

## 🎨 Screens

### 1. Recipes List Screen
- Displays all recipes in a masonry grid layout
- Each card shows:
  - Recipe image
  - Recipe name
  - Preparation time and calories
  - Rating and difficulty level
- Smooth animations on card load
- Pull-to-refresh functionality
- Error handling with retry button

### 2. Recipe Detail Screen
- Full recipe information including:
  - Large recipe image with animated AppBar
  - Recipe title and ratings
  - Cuisine type and difficulty
  - Nutritional information (prep time, cook time, servings, calories)
  - Ingredients list with bullet points
  - Step-by-step instructions with numbered steps
  - Tags and categories
- Smooth page transition animations

## 🎨 Animations Implemented

1. **Implicit Animations**:
   - Scale and fade animations on recipe cards during load
   - Implicit duration animations for smooth transitions

2. **Explicit Animations**:
   - Slide transition on detail page content
   - Custom AnimationController for complex sequences

3. **Loading States**:
   - Shimmer effect while loading recipes
   - Smooth circular progress indicator

## 🔌 API Integration

The app uses the following endpoints from DummyJSON API:

```
Base URL: https://dummyjson.com

GET /recipes
- Returns list of recipes with pagination support
- Query parameters: skip, limit

GET /recipes/{id}
- Returns detailed information about a specific recipe
```

### Response Structure:
```json
{
  "id": 1,
  "name": "Classic Margherita Pizza",
  "ingredients": ["Pizza dough", "Tomato sauce", ...],
  "instructions": ["Preheat oven...", ...],
  "prepTimeMinutes": 20,
  "cookTimeMinutes": 15,
  "servings": 4,
  "difficulty": "Easy",
  "cuisine": "Italian",
  "caloriesPerServing": 300,
  "tags": ["Pizza", "Italian"],
  "image": "https://...",
  "rating": 4.6,
  "reviewCount": 98,
  "mealType": ["Dinner"]
}
```

## 🛠️ Building for Production

### Android
```bash
flutter build apk
```

### iOS
```bash
flutter build ios
```

### Web
```bash
flutter build web
```

## 📝 Project Details

- **Duration**: 2 weeks deadline
- **Score**: 20 points
- **Architecture**: Feature-Based Clean Architecture
- **State Management**: Riverpod (FutureProvider)
- **API**: DummyJSON API (https://dummyjson.com)

## ✅ Requirements Met

- ✅ Flutter app using REST API
- ✅ Displays recipe list with key information (image, name, cuisine, difficulty, time, rating, calories, servings)
- ✅ Second screen with detailed recipe information (ingredients, instructions)
- ✅ Animations implemented (Implicit and Explicit Flutter animations)
- ✅ Dio package for API calls
- ✅ Minimum 2 screens (List + Detail)
- ✅ Feature-based architecture
- ✅ Error handling and retry functionality
- ✅ Shimmer loading effects
- ✅ Responsive design
- ✅ Beautiful UI with custom theme

## 🐛 Troubleshooting

### Build Issues

1. **JSON serialization errors**:
   ```bash
   flutter pub run build_runner clean
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

2. **Dependency conflicts**:
   ```bash
   flutter pub upgrade
   flutter pub get
   ```

3. **Image loading issues**:
   - Ensure internet connection
   - Check API endpoint availability

## 📚 Additional Notes

- The app follows Material Design 3 guidelines
- Google Fonts (Poppins) is used for typography
- Custom color scheme: Primary (#6F35FC), Secondary (#FFA502)
- All screens are responsive and tested on various device sizes
- Error states are handled gracefully with user-friendly messages

## 🎓 Learning Resources

This project demonstrates:
- Clean Architecture principles
- SOLID principles (Single Responsibility, Open/Closed)
- Riverpod state management best practices
- REST API integration with error handling
- Flutter animations and transitions
- Responsive UI design
- JSON serialization in Flutter

## 📧 Contact

For questions or issues, please feel free to reach out.

---

**Happy cooking! 👨‍🍳** 🍕
