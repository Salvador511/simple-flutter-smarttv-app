# Smart TV App

A Smart TV interface demo built with Flutter. Includes DPAD support, focus-based navigation, and Android TV Leanback configuration.

## Project Overview

This project is a functional prototype of a smart television application (Android TV/Google TV) designed for streaming content exploration. The interface is optimized for large screens and remote control (DPAD) navigation, featuring focus-based interaction, sectioned carousels, and a dynamic hero banner that responds to the current selection. It serves as a foundation to validate TV UX patterns and accelerate integration with real backend services.

**Key Features:**
- Native Android TV/Google TV support with Leanback launcher integration
- Focus-based navigation system optimized for remote control interaction
- Dynamic hero banner showcasing selected content metadata and artwork
- Horizontal content carousels organized by sections
- YouTube trailer playback within a modal dialog
- Streaming service badges with visual focus feedback
- Dark theme scaled for large displays

## Requirements

- Flutter 3.10 or higher
- Android SDK with Android TV system image (Google TV or Fire TV)
- Android TV device or configured emulator (Impeller disabled in `AndroidManifest.xml` for better emulator stability)

## Setup

1. Install dependencies:
	```sh
	flutter pub get
	```
2. Run static analysis:
	```sh
	flutter analyze
	```
3. Launch the app on your device or emulator:
	```sh
	flutter run -d <device_id>
	```

## How to Navigate the Prototype

You can use an Android TV remote control or keyboard:

**Controls:**
- **Arrow keys (DPAD)**: Move focus between cards, chips, and buttons
- **OK/Enter**: Activate the focused element (open trailer, navigate to section, etc.)
- **Back/Esc**: Go back or close dialogs (e.g., trailer dialog)
- **System Home**: Minimize the app (standard Android TV behavior)

**Suggested Flow:**

1. On the home screen, you'll see a hero banner displaying information about the selected item
2. Navigate horizontally through content carousels; the banner updates as focus changes
3. Press OK on a content card to open the trailer dialog (YouTube) and validate basic controls
4. Use Back to close the dialog and continue exploring streaming service chips

## Implemented Functionalities

### Navigation & Focus Management
- Complete DPAD support with focus groups for intuitive remote control navigation
- Real-time focus tracking that synchronizes hero banner content with user selection
- Smooth focus transitions between UI elements with visual feedback

### Content Presentation
- **Dynamic Hero Banner**: Displays poster art, title, description, rating, and metadata of the currently focused content
- **Horizontal Carousels**: Content organized by sections (Featured, Action, Comedy, Drama, etc.)
- **Streaming Service Badges**: Visual chips showing available platforms (Netflix, Prime Video, Disney+, etc.) with focus states

### Media Playback
- YouTube trailer playback using `youtube_player_flutter` package
- Modal dialog interface accessible via remote control
- Playback controls integrated with DPAD navigation

### Android TV Optimization
- Leanback launcher compatibility with proper manifest declarations (`android:banner`, categories)
- Dark theme optimized for TV viewing distance and large screens
- Performance optimization with Impeller disabled for emulator stability

### Architecture & Data
- Repository pattern for data management (`ContentRepository`)
- Local JSON-based content loading from `assets/data/`
- Typed domain models (`Movie`, `MovieSection`, `StreamingService`)
- Modular UI components with separation of concerns

### Code Reference Points
- **Theme & app configuration**: `lib/app/smart_tv_app.dart` and `lib/main.dart`
- **Local data loading**: `lib/data/content_repository.dart` reading `assets/data/*.json`
- **Domain models**: `lib/models/` (`movie.dart`, `service.dart`)
- **Main UI & focus navigation**: `lib/ui/home/` and `lib/ui/shared/`

## Sample Data

- `assets/data/movies.json`: Catalog with sections, metadata, and YouTube trailer URLs
- `assets/data/services.json`: Streaming services associated with each content item
- Both files are loaded through `ContentRepository` and can be replaced with real data while maintaining the structure

## Architecture

- `lib/app`: Global theme configuration (`SmartTvApp`)
- `lib/data`: Repository layer for reading bundled JSON files
- `lib/models`: Typed models (`Movie`, `MovieSection`, `StreamingService`)
- `lib/ui`: Widgets focused on focus navigation, carousels, hero banner, and trailer dialog

## Customization Suggestions

- Replace JSON files with your own API or backend while maintaining keys and relationships
- Adjust styles, typography, and brand assets (posters, services, icons)
- Extend detail view or integrate authentication/playback state management
- Add more content categories and filtering options
- Implement user profiles and watch history

## Team Credits

**Salvador Orozco** — Tech Lead & Flutter Engineer  
Responsible for project architecture, Android TV integration, and focus navigation system implementation.

**Roberto Rocha** — Frontend Flutter Developer  
Developed UI components, content carousels, and media playback features.

**Alejandra Mandufaker** — UX/UI Designer & Product Strategist  
Created the user experience design, visual interface, and TV-optimized interaction patterns.
