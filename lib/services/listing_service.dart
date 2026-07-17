import 'package:flutter/foundation.dart';
import '../models/book_listing.dart';
import '../data/mock_data.dart';

class ListingService {
  // Private constructor
  ListingService._privateConstructor();

  // Single shared instance
  static final ListingService instance = ListingService._privateConstructor();

  // List notifier initialized with mock data
  final ValueNotifier<List<BookListing>> listingsNotifier =
      ValueNotifier<List<BookListing>>([...mockBookListings]);

  // Dark Mode Theme State
  final ValueNotifier<bool> isDarkModeNotifier = ValueNotifier<bool>(false);

  // Read current list
  List<BookListing> get listings => listingsNotifier.value;

  // Add a listing
  void addListing(BookListing newBook) {
    // Insert new book at the beginning of the list
    listingsNotifier.value = [newBook, ...listingsNotifier.value];
  }

  // Filter listings by a contact identifier (simulating logged in user posts)
  List<BookListing> getUserListings(String userContact) {
    return listingsNotifier.value
        .where((book) => book.contactDetails == userContact)
        .toList();
  }

  // Toggle Dark Mode
  void toggleDarkMode(bool value) {
    isDarkModeNotifier.value = value;
  }
}
