# UI/UX Layout Specification (ui_spec.md)

This document details the UI/UX specifications for the Student Barter App, covering theme colors, widget layouts, and form validation constraints.

## 1. Theme Colors

The application uses the following color palette to establish a distinct, friendly, and clean aesthetic:

*   **Primary Color (Deep Indigo):** `0xFF3F51B5` (Material Indigo)
*   **Accent Color (Vibrant Amber):** `0xFFFFC107` (Material Amber)
*   **Background Color (Off-White):** `0xFFF5F5F5` (Neutral Light Grey)

## 2. BookCard Component Layout

The `BookListingCard` widget represents individual listings in the feed and user profile. It should be built inside a `Card` widget with:

*   **Elevation:** `2.0` (to give subtle separation from the background)
*   **Shape:** `RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0))`
*   **Margin:** `EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0)`
*   **Padding:** `EdgeInsets.all(16.0)` internally.

### Widget Hierarchy & Layout Rules:
1.  **Top Row (Title & Condition Tag):**
    *   **Title:** Expanded left-aligned text, styling: `fontSize: 18.0`, `fontWeight: FontWeight.bold`, color: Deep Indigo. Max lines of 2 with ellipsis overflow.
    *   **Condition Tag:** A small `Chip` or container to the right with rounded corners, background color using Amber lightened or primary-colored border, text color depending on the tag styling.
2.  **Middle Segment (Vertical Column):**
    *   **Education Level Badge:** Row with standard label icon (`Icons.school`) + text styling. Label: "Education Level: [level]".
    *   **Exchange Target:** Row with exchange icon (`Icons.swap_horiz`) + text styling. Label: "Exchange for: [target]" in a vibrant, bold style.
3.  **Bottom Segment (Contact Info):**
    *   **Contact Details Box:** A styled colored container at the bottom with light primary/accent background and deep color text, showing contact information like phone/email with contact icon (`Icons.contact_mail`).

## 3. Form Validation Constraints for 'Post Book' Fields

The "Post Book" page contains a `Form` widget with validation constraints. Fields are checked when the user presses the "Post Listing" button:

1.  **Book Title:**
    *   *Type:* Text input.
    *   *Constraint:* Cannot be empty or purely whitespace.
    *   *Error Message:* `"Please enter a book title"`
2.  **Education Level:**
    *   *Type:* Dropdown selection (e.g., High School, University, Primary, Other).
    *   *Constraint:* Must select a valid level option.
    *   *Error Message:* `"Please select an education level"`
3.  **Book Condition:**
    *   *Type:* Dropdown selection (e.g., New, Like New, Good, Fair, Poor).
    *   *Constraint:* Must select a valid condition option.
    *   *Error Message:* `"Please select the book's condition"`
4.  **Exchange Target:**
    *   *Type:* Text input describing what book/item they want in return.
    *   *Constraint:* Cannot be empty or purely whitespace.
    *   *Error Message:* `"Please specify what you want to exchange this book for"`
5.  **Contact Details:**
    *   *Type:* Text input (Email or Phone).
    *   *Constraint:* Cannot be empty, and must match either a valid email format or simple phone layout.
    *   *Error Message (empty):* `"Please provide contact details"`
    *   *Error Message (invalid):* `"Please provide a valid email address or phone number"`
