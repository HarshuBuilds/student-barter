class BookListing {
  final String id;
  final String title;
  final String educationLevel;
  final String condition;
  final String exchangeTarget;
  final String contactDetails;

  BookListing({
    required this.id,
    required this.title,
    required this.educationLevel,
    required this.condition,
    required this.exchangeTarget,
    required this.contactDetails,
  });

  // Copy with method to allow updating listings easily if needed
  BookListing copyWith({
    String? id,
    String? title,
    String? educationLevel,
    String? condition,
    String? exchangeTarget,
    String? contactDetails,
  }) {
    return BookListing(
      id: id ?? this.id,
      title: title ?? this.title,
      educationLevel: educationLevel ?? this.educationLevel,
      condition: condition ?? this.condition,
      exchangeTarget: exchangeTarget ?? this.exchangeTarget,
      contactDetails: contactDetails ?? this.contactDetails,
    );
  }
}
