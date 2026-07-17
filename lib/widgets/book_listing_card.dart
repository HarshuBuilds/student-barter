import 'package:flutter/material.dart';
import '../models/book_listing.dart';


class BookListingCard extends StatelessWidget {
  final BookListing listing;

  const BookListingCard({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Card(
      elevation: 3.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      color: isDark ? Colors.grey[900] : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Title & Condition Tag
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    listing.title,
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF3F51B5), // Deep Indigo in light
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8.0),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFC107).withValues(alpha: 0.2), // Light Amber BG
                    borderRadius: BorderRadius.circular(20.0),
                    border: Border.all(
                      color: const Color(0xFFFFC107),
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    listing.condition,
                    style: const TextStyle(
                      fontSize: 12.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD89B00), // Darker amber for readability
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            
            // Middle Segment: Education Level
            Row(
              children: [
                Icon(
                  Icons.school_outlined,
                  size: 18.0,
                  color: isDark ? Colors.grey[400] : Colors.grey[700],
                ),
                const SizedBox(width: 8.0),
                Text(
                  'Education Level: ',
                  style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.grey[300] : Colors.grey[800],
                  ),
                ),
                Text(
                  listing.educationLevel,
                  style: TextStyle(
                    fontSize: 14.0,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8.0),
            
            // Middle Segment: Exchange Target
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.swap_horiz,
                  size: 18.0,
                  color: isDark ? Colors.amber[200] : const Color(0xFF3F51B5),
                ),
                const SizedBox(width: 8.0),
                Text(
                  'Exchange for: ',
                  style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.amber[200] : const Color(0xFF3F51B5),
                  ),
                ),
                Expanded(
                  child: Text(
                    listing.exchangeTarget,
                    style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.amber[200] : const Color(0xFF3F51B5),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            
            // Bottom Segment: Contact Box
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: isDark 
                    ? Colors.grey[800] 
                    : const Color(0xFF3F51B5).withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(
                  color: isDark ? Colors.grey[700]! : const Color(0xFF3F51B5).withValues(alpha: 0.15),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.contact_mail_outlined,
                    size: 18.0,
                    color: Color(0xFF3F51B5),
                  ),
                  const SizedBox(width: 8.0),
                  Text(
                    'Contact: ',
                    style: TextStyle(
                      fontSize: 13.0,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.grey[300] : Colors.grey[800],
                    ),
                  ),
                  Expanded(
                    child: Text(
                      listing.contactDetails,
                      style: const TextStyle(
                        fontSize: 13.0,
                        fontWeight: FontWeight.w500,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
