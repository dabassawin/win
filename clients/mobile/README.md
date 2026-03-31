# 📱 Mobile Client — Android (Kotlin)

This directory is reserved for the Android mobile application.

## Setup Instructions

1. **Open Android Studio** and select **"New Project"**
2. Choose **"Empty Activity"** (Compose or Views — your preference)
3. Set the project location to this `clients/mobile/` directory
4. Use the following settings:
   - **Language**: Kotlin
   - **Minimum SDK**: API 26 (Android 8.0)
   - **Package name**: `com.dabassawin.win` (or your preference)
   - **Build configuration language**: Kotlin DSL (`build.gradle.kts`)

## Recommended Architecture

Use **MVVM (Model-View-ViewModel)** pattern:

```
app/src/main/java/com/dabassawin/win/
├── data/
│   ├── models/          # Data classes
│   ├── repositories/    # Data access layer
│   └── remote/          # API service (Retrofit)
├── ui/
│   ├── screens/         # Activity/Fragment/Compose screens
│   └── viewmodels/      # ViewModels
└── di/                  # Dependency injection (Hilt)
```

## Key Dependencies to Add

- **Retrofit** — HTTP client for API calls to the Go backend
- **Hilt** — Dependency injection
- **Coroutines** — Async operations
- **Navigation Component** — Screen navigation
