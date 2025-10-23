# Food-Q: A Responsive Food Delivery App UI

**Food-Q** is a modern food delivery application UI built with Flutter. It is designed to be fully responsive, adapting seamlessly from mobile phone sizes to wide desktop screens (320–1440px).

This project demonstrates minimalist state management using `ChangeNotifier` for a dynamic shopping cart and features a clean, responsive UI design.

<br>

## Screenshots

| Page | Desktop and Mobile View |
| :---: | :---: |
| Home | ![Screenshot](assets/screenshots/home_screen.png) |
| Cart | ![Screenshot](assets/screenshots/cart_screen.png) |
| Detail | ![Screenshot](assets/screenshots/detail_screen.png) |

<br>

## Features

  * **Fully Responsive UI (Mobile-First):**

      * **Mobile (\< 600px):** Utilizes a horizontal `ListView` for the "Favorites" section.
      * **Tablet/Desktop (\>= 600px):** Uses a dynamic `GridView` (`SliverGridDelegateWithMaxCrossAxisExtent`) that adjusts the column count based on available space.
      * **Detail Page:** Switches from a single-column layout on mobile to a two-column master-detail layout on tablet/desktop.

  * **Cart State Management (`CartService`):**

      * Employs `ChangeNotifier` and `AnimatedBuilder` for efficient, minimal state management.
      * **Sliding Cart Panel:** An animated `AnimatedPositioned` cart panel slides in from the left, complete with a background scrim.
      * **Quantity Badge:** The cart icon in the header displays a real-time badge of the total item count.
      * **Item Management:** Add, decrease, or remove items directly from the cart panel.

  * **Other Functional Features:**

      * **Dynamic Search:** Real-time filtering for food items by both **Name** and **Tag**.
      * **Favorites Management:** Toggle items as favorites, which instantly updates the "Favorites" section.
      * **Additive Selection:** Choose toppings (additives) on the detail page before adding an item to the cart.
      * **Hero Animations:** Smooth image transitions from the `HomeScreen` to the `DetailScreen`.
      * **Dynamic Tags:** Tag chips are automatically summarized to "+n" if the tag count exceeds two.

<br>

## Technical Concepts Demonstrated

  * **Responsive Design:** Use of `LayoutBuilder`, `MediaQuery`, and `ConstrainedBox` to create custom UI breakpoints.
  * **State Management:** Simple implementation of the provider pattern using `ChangeNotifier` (`CartService`).
  * **Animations:** Use of `AnimatedPositioned` (for the cart panel) and `Hero` (for image transitions).
  * **Custom UI & Theming:** Implementation of a custom dark theme (`ThemeData`), use of `Stack` for badges and icons, and custom fonts — "Oxygen" — via `google_fonts`.

<br>

## Try It Out!

To run this project locally:

1.  **Clone this repository:**

    ```bash
    git clone https://github.com/MQAFSI23/food_app.git
    cd food_app
    ```

2.  **Install dependencies:**

    ```bash
    flutter pub get
    ```

3.  **Run the application:**

    ```bash
    flutter run
    ```

<br>

## Core Packages Used

  * **[google\_fonts](https://pub.dev/packages/google_fonts)**: To easily load and use custom fonts (e.g., "Oxygen").
  * **[provider](https://pub.dev/packages/provider)** (Implicit): The `ChangeNotifier` concept is part of the Flutter SDK and is the core of the Provider package.