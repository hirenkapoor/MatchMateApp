# 🤝 MatchMate

**MatchMate** is a SwiftUI-based iOS matchmaking app that fetches randomized user profiles from the [RandomUser API](https://randomuser.me/).  
It supports paginated data loading, offline caching with Core Data, and lets users accept or decline matches. The app follows Clean Architecture and MVVM patterns, leveraging modern Swift concurrency and Combine for reactive data flow.

---

## 🧱 Architecture Overview

This project follows **Clean Architecture** principles:

- **Presentation Layer**: SwiftUI views and ViewModels managing UI state with Combine  
- **Domain Layer**: Business entities (`MatchUser`) and use cases (fetching/updating matches)  
- **Data Layer**: Handles API fetching, DTO mapping, caching with Core Data, repository implementation  
- **Core Layer**: Shared utilities such as DI container, network service, Core Data stack, and constants  

**Data Flow:**  
`View → ViewModel → UseCase → Repository → Data Sources (Network + Storage)`

---

## 🚀 Features

- **Paginated Matches Loading**  
  Fetches user profiles page-by-page with infinite scrolling

- **Offline Support**  
  Caches matches locally with Core Data for offline availability

- **Accept/Decline Matches**  
  Users can accept or decline profiles, with status persisting across app launches

- **Robust Error Handling**  
  Friendly error messages for network and decoding failures

- **Dependency Injection**  
  Centralized DI container for easy dependency management and testing

- **Image Loading with Kingfisher**  
  Efficient async image loading and caching

---

## 📁 Folder Structure

MatchMate/
- Core/ # Utilities: DI, network, persistence
- Data/ # DTOs, mappers, repositories
- Domain/ # Business entities and use cases
- Presentation/ # SwiftUI Views, ViewModels, UI components
- MatchMateApp.swift # App entry point
---

## 🛠 Technologies Used

- SwiftUI  
- Combine  
- MVVM  
- Clean Architecture  
- Dependency Injection  
- Core Data  
- Kingfisher (for image loading)  
- Swift concurrency (async/await)

---

## ⚙️ Setup Instructions

1. Clone or download the repository  
2. Open `MatchMate.xcodeproj` in Xcode 14 or later  
3. Build and run on iOS Simulator or device  
4. Matches will load with pagination, you can accept or decline matches, and data will be cached offline

---

## 👨‍💻 Author

**Hiren Kapoor**  
Date Created: August 7, 2025

---
