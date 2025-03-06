# Memento - Your Stories, Beautifully Told

Memento is a Flutter application that helps you create and share beautiful stories from your travel photos. Using AI-powered narrative generation, it transforms your photos into engaging stories that capture the essence of your adventures.

## Features

- **AI-Powered Storytelling**: Automatically generate engaging narratives from your photos
- **Photo Management**: Upload and organize multiple photos for each story
- **Location Tagging**: Add location context to your stories
- **Interactive Gallery**: View photos in a beautiful, interactive gallery
- **Social Features**: Like and share stories with others
- **User Profiles**: Customize your profile and manage your stories
- **Theme Support**: Choose between light, dark, or system theme
- **Push Notifications**: Stay updated with story interactions

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Firebase project
- OpenAI API key

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/memento.git
   cd memento
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Configure Firebase:
   - Create a new Firebase project
   - Add your Android and iOS apps
   - Download and add the configuration files:
     - `google-services.json` for Android
     - `GoogleService-Info.plist` for iOS
   - Enable Authentication, Firestore, and Storage services

4. Set up environment variables:
   - Create a `.env` file in the project root
   - Add your OpenAI API key:
     ```
     OPENAI_API_KEY=your_api_key_here
     ```

5. Run the app:
   ```bash
   flutter run
   ```

### Configuration

The app can be configured through several constants in `lib/core/constants/app_constants.dart`:

- `minPhotosPerStory`: Minimum number of photos required for a story
- `maxPhotosPerStory`: Maximum number of photos allowed per story
- `minPasswordLength`: Minimum password length for user accounts

## Architecture

The app follows a clean architecture pattern with the following layers:

- **Presentation**: UI components and screens
- **Domain**: Business logic and models
- **Data**: Repositories and data sources
- **Core**: Shared utilities and services

### Key Technologies

- **Flutter**: UI framework
- **Riverpod**: State management
- **Firebase**: Backend services
- **OpenAI**: AI narrative generation
- **GoRouter**: Navigation
- **Freezed**: Code generation
- **PhotoView**: Image viewing

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- [Flutter](https://flutter.dev)
- [Firebase](https://firebase.google.com)
- [OpenAI](https://openai.com)
- [Photo View](https://pub.dev/packages/photo_view)
- [Share Plus](https://pub.dev/packages/share_plus)
