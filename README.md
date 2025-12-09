AI Assistant — iOS (SwiftUI)
AI Assistant is a modern SwiftUI application that provides a chat experience with simulated AI responses. The UI includes a message list, input bar, quick reply suggestions, typing indicators, and modular screens# chat_ai_assistant
This is the chat ai assistant demo app for ui design

This README covers:
Project setup steps
Architecture overview
Feature list
Dependencies

🛠️ Project Setup
Requirements
Tool    Version
Xcode    15.0 or higher
Swift    5.9 or higher
iOS    17.0+
Language    Swift
UI Framework    SwiftUI

1- Clone the Repository:
git clone https://github.com/amit123ios/chat_ai_assistant.git
cd chat_ai_assistant

2- Open in Xcode
open AI Assistant.xcodeproj

Dependencies
The project currently does not use external Swift Packages.
Everything is built with native SwiftUI APIs.
If you add APIs later (e.g., OpenAI, Firebase), update this section.

Run the App
Select iOS Simulator (iPhone 15 recommended)
Press ⌘ + R
The app will launch in the simulator

Project Architecture Overview
The app uses a simple MVVM architecture optimized for SwiftUI and the modern observation system:
View ⇄ ViewModel ⇄ Model
Where:
View: render UI using declarative SwiftUI
ViewModel: UI logic + state mutation, ObservableObject , @Published
Model: data structures (ChatMessage, types, constants)

Features
Chat interface UI (text input + send button)
Placeholder AI responses
Quick reply suggestions
Typing indicator
Smooth animations
MVVM with modern SwiftUI
Better lifecycle for model using @State


Contact
If you have questions or suggestions, feel free to raise an issue or connect on.
email: akumar279182@gmail.com


