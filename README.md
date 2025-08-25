# Flutter Shopping App

## Project Overview
The **Flutter Shopping App** is a beginner-friendly Flutter project showcasing essential features like custom fonts, navigation, form validation, animations, and interactive shopping elements. The app includes a welcome screen, sign-up and sign-in forms, smooth page transitions, and a shopping home page with products and offers.

## Features
- **Welcome Screen**
  - AppBar with custom font.
  - Two images (local + online) displayed in a row.
  - Custom styled fonts and colors.
  - Buttons for Sign-Up and Sign-In.

- **Sign-Up / Sign-In Forms**
  - Full validation for inputs:
    - Full Name (first letter uppercase)
    - Email (contains @)
    - Password (minimum 6 characters)
    - Confirm Password (must match password)
  - Success dialogs after submission.
  - Navigation to the shopping home page after authentication.

- **Animated Navigation**
  - Smooth fade transitions between screens.

- **Shopping Home Page**
  - AppBar titled "Our Products".
  - Horizontal PageView for featured items.
  - GridView for products (2 per row) with add-to-cart functionality.
  - SnackBar feedback when adding items to the cart.
  - "Hot Offers" section with vertical scrollable ListView.

## Setup Instructions

1. **Clone the Repository:**
   ```bash
   git clone <repository-url>
   cd shopping_app
   ```

2. **Install Dependencies:**
   Ensure you have Flutter installed. Run:
   ```bash
   flutter pub get
   ```

3. **Add Assets:**
   - Place your **custom font** (Suwannaphum-Regular.ttf) in `assets/fonts/`.
   - Place your **local images** in `assets/images/`.
   - Update `pubspec.yaml` accordingly:
     ```yaml
     flutter:
       assets:
         - assets/images/
       fonts:
         - family: Suwannaphum
           fonts:
             - asset: assets/fonts/Suwannaphum-Regular.ttf
     ```

4. **Run the App:**
   ```bash
   flutter run
   ```

5. **Navigate the App:**
   - Start at the welcome screen.
   - Sign-Up or Sign-In to access the shopping home screen.

---

This app can be extended with backend integration, state management (e.g., Provider), and database support for a full e-commerce experience.
