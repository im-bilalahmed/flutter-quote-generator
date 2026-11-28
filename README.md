#  Quote Generator App

A simple and clean Flutter app that shows a random inspirational quote every time you open it or tap a button.

Built as **Task 2** of the **CodeAlpha App Development Internship**.

##  Features

- Animated splash screen (zoom, fade and slide animations)
- Shows a random quote every time the app opens
- "New Quote" button that always shows a different quote
- Quote text and author name displayed clearly
- Clean and minimal UI with one consistent purple theme
- Works completely offline (no internet or permissions needed)

##  Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **Dependencies:** None (only built-in Flutter packages)

##  Project Structure

```
lib/
├── main.dart              # App entry point
├── app_theme.dart         # Central colors and theme
├── splash_screen.dart     # Animated splash screen
├── dashboard_screen.dart  # Main screen with quote and button
├── quote.dart             # Quote model (text + author)
└── quotes_data.dart       # List of all quotes
```

##  How to Run

1. Install [Flutter](https://docs.flutter.dev/get-started/install)
2. Clone this repository:
   ```
   git clone https://github.com/im-bilalahmed/CodeAlpha_QuoteGenerator.git
   ```
3. Go to the project folder:
   ```
   cd CodeAlpha_QuoteGenerator
   ```
4. Get the packages:
   ```
   flutter pub get
   ```
5. Run the app:
   ```
   flutter run
   ```

##  What I Learned

- Building multiple screens and navigating between them
- Creating animations with `AnimationController` and `Tween`
- Managing state with `StatefulWidget` and `setState`
- Keeping a consistent design with a central theme file
- Organizing code into separate files

##  Author

**Bilal**
Software Engineering Graduate, AUST

---
*Made during the CodeAlpha Internship*