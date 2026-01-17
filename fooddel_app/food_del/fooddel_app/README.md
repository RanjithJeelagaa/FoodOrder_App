# Food Delivery App

## Overview
This is a Flutter-based food delivery application inspired by popular platforms like Swiggy and Zomato. The app features a visually appealing design, smooth animations, and a user-friendly interface for seamless navigation.

## Features
- **User Authentication**: Users can log in and manage their profiles.
- **Restaurant Listings**: Browse through a variety of restaurants with detailed information.
- **Menu Items**: View and order food items from selected restaurants.
- **Cart Management**: Add, modify, and view items in the cart.
- **Order History**: Keep track of past orders.
- **Contact Us**: A dedicated page for user inquiries and feedback.
- **Responsive Design**: The app is designed to work on various screen sizes.

## Project Structure
```
fooddel_app
├── lib
│   ├── main.dart
│   ├── pages
│   │   ├── home.dart
│   │   ├── login.dart
│   │   ├── contact.dart
│   │   ├── restaurant_details.dart
│   │   ├── cart.dart
│   │   ├── profile.dart
│   │   └── order_history.dart
│   ├── widgets
│   │   ├── animated_login.dart
│   │   ├── navigation_bar.dart
│   │   ├── hover_button.dart
│   │   ├── food_item_card.dart
│   │   └── restaurant_card.dart
│   ├── models
│   │   ├── user.dart
│   │   ├── restaurant.dart
│   │   ├── menu_item.dart
│   │   └── order.dart
│   ├── utils
│   │   ├── theme.dart
│   │   ├── colors.dart
│   │   └── animations.dart
│   ├── assets
│   │   ├── fonts
│   │   └── logo
│   │       └── fd_logo.svg
│   └── services
│       ├── api_service.dart
│       ├── auth_service.dart
│       └── cart_service.dart
├── pubspec.yaml
└── README.md
```

## Setup Instructions
1. **Clone the Repository**: 
   ```
   git clone <repository-url>
   cd fooddel_app
   ```

2. **Install Dependencies**: 
   ```
   flutter pub get
   ```

3. **Run the Application**: 
   ```
   flutter run
   ```

## Technologies Used
- **Flutter**: For building the cross-platform mobile application.
- **Firebase**: For backend services including authentication and database.
- **Google Maps**: For displaying restaurant locations.

## Contributing
Contributions are welcome! Please open an issue or submit a pull request for any enhancements or bug fixes.

## License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.