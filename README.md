# GameReviewer iOS

A modern iOS game reviewing application built with SwiftUI, featuring offline-first architecture with Core Data persistence and Firebase integration.

## 📱 Purpose & Target Audience

**Purpose**: GameReviewer solves the problem of fragmented game information and reviews by providing a centralized platform where gamers can discover, review, and rate games across multiple platforms.

**Target Audience**: 
- Casual and hardcore gamers seeking reliable game reviews
- Gaming enthusiasts who want to share their gaming experiences
- Users looking for game recommendations based on community ratings

**Real-World Problem Solved**: Helps users make informed purchasing decisions by providing authentic community-driven reviews and ratings, reducing the risk of buying disappointing games.

## ✨ Features

### User Features
- **Browse Games**: Grid-based game catalog with search functionality
- **Game Details**: Comprehensive game information with image slideshow
- **Reviews & Ratings**: Read and write game reviews with star ratings
- **User Authentication**: Secure login and signup with Firebase
- **Offline Mode**: Access cached games and reviews without internet
- **Dark/Light Theme**: Customizable theme with persistent preference
- **Pull-to-Refresh**: Manual sync with Firebase for latest data

### Admin Features
- **Add Games**: Admin panel for adding new games to the catalog
- **Platform Selection**: Multi-platform support (PC, PlayStation, Xbox, etc.)
- **Style Tagging**: Categorize games by genre and style

### 1. ✅ SwiftUI Components & Customization

**Advanced UI Elements:**
- Custom SwiftUI components: `GameCardView`, `RatingStarsView`, `SearchBarView`, `AddReviewView`
- Custom ViewModifiers: `CardStyle`, `ThemeAware`, `ShimmerEffect`, `PressAnimation`
- Advanced animations: Shimmer loading effects, press animations, view transitions
- Gesture recognizers: Tap gestures, drag gestures for interactive feedback
- Adaptive layouts: LazyVGrid for responsive game grid, custom FlowLayout for tag wrapping

**Custom Components:**
```swift
// Example: Custom GameCardView with AsyncImage and animations
GameCardView(game: game)
    .cardStyle()
    .pressAnimation()
```

### 2. ✅ Navigation & Architecture

**NavigationStack Implementation:**
- Modern SwiftUI navigation with `NavigationStack`
- Programmatic navigation using state bindings
- Sheet presentations for modal views
- Deep navigation hierarchy support

**MVVM Architecture:**
- Separation of concerns with ViewModels
- Observable pattern for reactive UI updates
- Clean data flow from Services → ViewModels → Views

### 3. ✅ Data Persistence & Networking

**Core Data Implementation:**
- Three entities: `GameEntity`, `ReviewEntity`, `CachedUserEntity`
- Offline-first architecture with cache-first data fetching
- Automatic sync with Firebase when online
- Full CRUD operations via `CoreDataManager`

**Networking:**
- Firebase Firestore for real-time data synchronization
- Firebase Authentication for user management
- Automatic background sync with local cache

**Offline Support:**
```swift
// Cache-first strategy
let cachedGames = CoreDataManager.shared.fetchGames()
// Then fetch from Firebase and update cache
```

### 4. ✅ Advanced iOS Features

**Custom Animations:**
- Shimmer effect for loading states
- Press animations on interactive elements
- Smooth view transitions with NavigationStack

**Adaptive Layouts:**
- Responsive grid layout with LazyVGrid
- Custom FlowLayout for platform/style tags
- Dynamic sizing based on screen dimensions

## 🏗️ Architecture

### MVVM Pattern

```
Views (SwiftUI)
    ↓
ViewModels (@Observable)
    ↓
Services (Firebase, CoreData)
    ↓
Models (Game, Review, User)
```

### Key Components

**ViewModels:**
- `AuthViewModel` - Authentication state management
- `HomeViewModel` - Game list and search logic
- `GameDetailsViewModel` - Game details and reviews
- `ProfileViewModel` - User profile management
- `AdminViewModel` - Game creation and validation

**Services:**
- `FirebaseService` - Firebase Firestore operations
- `AuthService` - Firebase Authentication
- `CoreDataManager` - Local persistence
- `ThemeManager` - Theme state management

**Views:**
- Authentication: `LoginView`, `SignupView`
- Main: `HomeView`, `GameDetailsView`, `ProfileView`, `AdminView`
- Components: `GameCardView`, `RatingStarsView`, `SearchBarView`, `AddReviewView`