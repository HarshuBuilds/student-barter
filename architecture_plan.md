# Architecture Plan: Student Barter App (MVP)

This document outlines the architectural plan for the Minimum Viable Product (MVP) of the Student Barter App. The app is designed to be an offline-only Flutter application utilizing local in-memory state management.

## 1. Folder Structure

```
lib/
├── main.dart
├── models/
│   └── book_listing.dart
├── screens/
│   ├── feed_screen.dart
│   ├── post_book_screen.dart
│   └── profile_screen.dart
├── widgets/
│   ├── book_listing_card.dart
│   └── bottom_nav_bar.dart
├── services/
│   └── listing_service.dart
└── utils/
    └── app_constants.dart
```

### Explanation:
- `main.dart`: Entry point of the application. Sets up MaterialApp and the main scaffold with navigation.
- `models/`: Contains data models. `book_listing.dart` defines the `BookListing` struct/class.
- `screens/`: Houses the main UI for each tab. Each file represents a distinct screen.
- `widgets/`: Contains reusable UI components. `book_listing_card.dart` displays individual book listings.
- `services/`: For business logic and data handling. `listing_service.dart` manages the in-memory book listings.
- `utils/`: For utility functions, constants, and helpers.

## 2. Widget Breakdown

- **`main.dart`**:
  - `StudentBarterApp` (StatelessWidget): Root widget, sets up theme (Indigo & Amber) and `MaterialApp`.
  - `MainNavigationScaffold` (StatefulWidget): Manages the `BottomNavigationBar` state and renders the currently active tab/screen.

- **`screens/feed_screen.dart`**:
  - `FeedScreen` (StatefulWidget): Displays a list of all active `BookListing`s.
  - Uses `ListView.builder` to efficiently render listings.
  - Displays a placeholder/empty-state if no listings exist.

- **`screens/post_book_screen.dart`**:
  - `PostBookScreen` (StatefulWidget): Form for users to create new `BookListing`s.
  - Includes text forms and selection dropdowns.
  - A submit button validation and add operation via `ListingService`.

- **`screens/profile_screen.dart`**:
  - `ProfileScreen` (StatelessWidget): Displays user-specific information, specifically their own posts.

- **`widgets/book_listing_card.dart`**:
  - `BookListingCard` (StatelessWidget): Displays details of a single `BookListing` inside a Card with clean formatting, badges, and contact button action.

## 3. State Strategy

- **Local In-Memory State**: All application state, specifically the list of `BookListing`s, is held in memory.
- **`listing_service.dart`**: This service acts as a singleton repository class responsible for:
  - Storing a list of `BookListing`s.
  - Triggering callbacks or state updates using `ValueNotifier<List<BookListing>>` or standard `ChangeNotifier` so that the Feed and Profile screens immediately reflect new listings.
  - Exposing simple APIs like `addListing(BookListing)` and `getListings()`.

## 4. Mock Data Setup

- Initial mock data will be pre-populated on singleton initialization to allow immediate use of the app and showcase look-and-feel.
