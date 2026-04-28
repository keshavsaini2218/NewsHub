# NewsHub 📰

> An iOS app that delivers real-time news from around the world, built with Swift, SwiftUI & MVVM architecture.

## 📱 Screenshots
<img width="321" height="637" alt="Screenshot 2026-04-29 at 1 47 18 AM" src="https://github.com/user-attachments/assets/f26044e2-3330-43e8-adfe-9085928ae419" />
============DARK MODE===========
<img width="326" height="636" alt="Screenshot 2026-04-29 at 1 47 46 AM" src="https://github.com/user-attachments/assets/2a7dbc88-8409-45dc-b0b6-589532c4be75" />
============DETAIL VIEW===========
<img width="319" height="640" alt="Screenshot 2026-04-29 at 1 49 38 AM" src="https://github.com/user-attachments/assets/784fe82e-4ee0-49d7-adb4-51a0d2e1f7c0" />



## 🚀 Features

- **Live News Feed** — Fetches real-time top headlines using NewsAPI
- **Category Filters** — Browse news by General, Business, Technology, Sports, Health, Entertainment & Science
- **Real-time Search** — Search news by any keyword instantly
- **Article Detail View** — Clean card-based detail page with full article info
- **Read Full Article** — Opens source article directly in Safari browser
- **Custom UI Design** — Fully custom designed with a consistent color palette
- **Error Handling** — Graceful handling of network failures with retry option

## 🛠 Tech Stack

- **Language:** Swift
- **UI Framework:** SwiftUI
- **Architecture:** MVVM (Model-View-ViewModel)
- **Networking:** URLSession with async/await
- **API:** [NewsAPI.org](https://newsapi.org)
- **Platform:** iOS 16+
- **Tools:** Xcode 15+

## 📂 Project Structure

```
NewsHub/
├── Models/
│   └── Article.swift               # News article data model (Codable, Hashable)
├── ViewModels/
│   └── NewsViewModel.swift         # Business logic, API calls & state management
├── Views/
│   ├── HomeView.swift              # Main screen with search, categories & news list
│   ├── NewsCardView.swift          # Reusable news card UI component
│   └── ArticleDetailView.swift     # Card-based article detail screen
├── Networking/
│   └── NewsService.swift           # URLSession API networking layer
├── Extensions.swift                # Color hex extension & custom shapes
└── ContentView.swift               # App entry point
```

## 🏗 Architecture

The app follows **MVVM (Model-View-ViewModel)** architecture:

```
NewsService (API Layer)
      ↓
NewsViewModel (Business Logic)
      ↓
Views (UI Layer)
```

- **Model** — `Article.swift` defines the data structure matching NewsAPI's JSON response
- **ViewModel** — `NewsViewModel.swift` handles all API calls, state management & search logic
- **View** — SwiftUI views observe the ViewModel and update automatically via `@Published`

## 📦 Installation

1. Clone the repository
   ```bash
   git clone https://github.com/keshavsaini2218/NewsHub.git
   ```
2. Open `NewsHub.xcodeproj` in Xcode
3. Get a free API key from [newsapi.org](https://newsapi.org)
4. In `NewsService.swift`, replace:
   ```swift
   private let apiKey = "YOUR_API_KEY_HERE"
   ```
   with your actual API key
5. Press `⌘ + R` to build and run on simulator or device

## 🔑 API Key Setup

This app uses [NewsAPI](https://newsapi.org) which is free for development:
1. Sign up at [newsapi.org](https://newsapi.org)
2. Copy your API key from the dashboard
3. Paste it in `NewsService.swift`

## 🧑‍💻 Author

**Keshav Saini**
GitHub: [@keshavsaini2218](https://github.com/keshavsaini2218)
