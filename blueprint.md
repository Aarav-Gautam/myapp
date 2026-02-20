# Unspoken - Sign Language Translator

## Overview

Unspoken is a mobile application built with Flutter that aims to bridge the communication gap between the deaf and hearing communities. It provides a suite of tools to facilitate real-time translation between sign language, speech, and text.

## Features

*   **Sign to Speech/Text:** Translates sign language from the device's camera into spoken words and text.
*   **Text/Speech to Sign:** Converts written or spoken text into animated 2D sign language representations.
*   **Learning Hub:** Offers a collection of short video lessons to help users learn sign language.
*   **AI Assistant:** An intelligent chatbot that can answer questions and provide information.

## Design and Style

The application will feature a modern and intuitive user interface, with a focus on simplicity and ease of use. The design will be guided by the following principles:

*   **Clean and Minimalist:** A clutter-free layout with a focus on the essential features.
*   **Visually Balanced:** A harmonious arrangement of UI elements with ample white space.
*   **Intuitive Navigation:** A bottom navigation bar for easy switching between the main features.
*   **Modern Components:** Use of contemporary UI components for a polished look and feel.
*   **Consistent Branding:** A consistent color scheme, typography, and iconography throughout the app.

## Project Plan

### 1. Project Setup
- Create `blueprint.md` to document the project.
- Add necessary dependencies to `pubspec.yaml` (`lucide_flutter` for icons).

### 2. Application Structure
- Create a `main.dart` file with a `MaterialApp` and a `Scaffold`.
- Implement a bottom navigation bar to switch between the different screens.

### 3. Screen Implementation
- **Translate Screen:**
    - Placeholder for the camera feed.
    - Text area to display the translated text.
- **Speak & Sign Screen:**
    - Text input field.
    - Button to initiate speech-to-text.
- **Learn Screen:**
    - Display a list of video lessons.
- **AI Assistant Screen:**
    - A chat interface for interacting with the AI.

### 4. Styling and Theming
- Create a `theme.dart` file to define the application's theme.
- Use a consistent color scheme and typography.
- Use `lucide_flutter` for icons to maintain consistency with the web version.
