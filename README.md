# 📰 News App

A modern and responsive **News Application built with Flutter** that delivers the latest headlines across multiple categories including Business, Entertainment, General, Health, Science, Sports, and Technology.

The app provides a clean and intuitive user interface while fetching real-time news from an external API. It is designed with a modular architecture and uses Bloc state management for efficient and scalable development.

---

## ✨ Features

- **Multiple News Categories**: Business, Entertainment, General, Health, Science, Sports, Technology
- **Real-Time News**: Fetches the latest news from a news API
- **Modern UI**: Clean and user-friendly interface
- **Fast Image Loading**: Cached images for better performance
- **Responsive Layout**: Works smoothly on different screen sizes
- **Category Navigation**: Easily browse different news topics
- **Optimised Performance**: Efficient state management using Bloc

---

## 🛠️ Tech Stack

- **Framework**: Flutter (Dart)
- **State Management**: Flutter Bloc
- **HTTP Client**: Dio
- **Image Handling**: cached_network_image
- **Architecture**: Modular project structure

---

## 📁 Project Structure

```
lib/
├── cubits/
│   └── news_cubit.dart        # State management for fetching news
├── models/
│   └── article_model.dart     # News article data model
├── services/
│   └── news_service.dart      # API communication
├── views/
│   └── home_view.dart         # Main application screen
├── widgets/
│   ├── news_tile.dart         # Widget for displaying a news item
│   └── category_list.dart     # Category selection widget
└── main.dart                  # Application entry point
```

---

## 🚀 Getting Started

### Prerequisites

Make sure you have installed:

- Flutter SDK **3.5.4 or higher**
- Dart SDK (included with Flutter)
- Android Studio or VS Code with Flutter extension

---

### Installation

1. Clone or download the project

2. Navigate to the project folder

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

---

### Building for Production

To build the application for release:

```bash
flutter build apk --release
```

Or for iOS:

```bash
flutter build ios --release
```

Or for Web:

```bash
flutter build web --release
```

---

## 📰 News Categories

The application provides news from the following categories:

- Business
- Entertainment
- General
- Health
- Science
- Sports
- Technology

Each category fetches relevant articles from the news API.

---

## 🧠 Application Logic

The application handles:

- Fetching news from the API using **Dio**
- Managing states using **Bloc/Cubit**
- Displaying articles with title, image, and description
- Loading and error states handling
- Efficient image caching for faster loading

---

## 🎨 UI Components

The UI is built using reusable widgets including:

- **Category List Widget** – Displays available news categories
- **News Tile Widget** – Shows article image, title, and description
- **News List View** – Displays articles in a scrollable list

---

## 🤝 Contributing

Contributions are welcome! Feel free to fork the repository and submit pull requests for improvements.

### Possible Enhancements

- Add search functionality
- Implement dark mode
- Add bookmarking for favourite articles
- Add offline reading support
- Improve UI animations
- Add pull-to-refresh

---

## 📷 Screenshots

<div align="center">
  <img src="screenshots/screenshot1.png" alt="Home Screen" width="30%" style="margin: 10px;">
  <img src="screenshots/screenshot2.png" alt="Category Selection" width="30%" style="margin: 10px;">
  <img src="screenshots/screenshot3.png" alt="News Articles List" width="30%" style="margin: 10px;">
  <img src="screenshots/screenshot4.png" alt="Article Details" width="30%" style="margin: 10px;">
  <img src="screenshots/screenshot5.png" alt="News Feed" width="30%" style="margin: 10px;">
  <img src="screenshots/screenshot6.png" alt="App Interface" width="30%" style="margin: 10px;">
</div>

---

## 📜 License

This project is open source and available for learning and development purposes.

---

## 📞 Contact

If you have any questions, feedback, or suggestions, feel free to get in touch. I’m happy to help!