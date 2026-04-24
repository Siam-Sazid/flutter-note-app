# Notes App - Caretutors Assessment

A robust, modern, and production-ready Notes application built with Flutter, following **Clean Architecture** principles and using **Supabase** as the cloud backend.

## 🚀 Project Overview
This application allows users to securely create, read, update, and delete personal notes. It features a complete authentication flow and a polished user interface with modern loading states and intuitive navigation.

## 🛠️ Technology Stack
- **Framework:** Flutter (Material 3)
- **Database & Auth:** [Supabase](https://supabase.com/) (PostgreSQL)
- **State Management:** `hooks_riverpod` + `flutter_hooks`
- **Navigation:** `go_router` (Auth-guarded)
- **Local Storage:** `shared_preferences` (for splash screen persistence)
- **UI/UX Components:** 
  - `shimmer` for skeleton loading states.
  - Custom reusable widget library (Buttons, TextFields, Cards).
  - Pull-to-refresh integration.

## ✨ Key Features
- **Splash Screen:** Appears on the first launch only to introduce the brand.
- **Secure Authentication:** Email and password-based login and registration with name metadata storage.
- **Inline Validation:** Real-time feedback for empty fields and incorrect credentials.
- **Complete CRUD:** Users can create, view, edit, and delete their own notes.
- **Advanced UI:**
  - Swipe-to-refresh for data synchronization.
  - Three-dot popup menu for contextual actions (Edit/Delete).
  - Password visibility toggle (Eye icon).
  - Custom shimmer loading effects for a smoother feel.

## 🏗️ Architecture
The project is built using **Clean Architecture** to ensure maintainability and testability:
- **Domain Layer:** Entities, Repository Interfaces, and Use Cases (Pure Dart).
- **Data Layer:** Models (JSON mapping), Repository Implementations, and Remote Data Sources.
- **Presentation Layer:** Controllers (Riverpod), Reusable Widgets, and UI Pages.

## 🖼️ Screenshots
| Splash Screen | Login Page | Register Page |
|:---:|:---:|:---:|
| <img src="assets/screenshots/1.jpeg" width="200"> | <img src="assets/screenshots/2.jpeg" width="200"> | <img src="assets/screenshots/3.jpeg" width="200"> |

| Incorrect Password | Home (Empty) | Add Note |
|:---:|:---:|:---:|
| <img src="assets/screenshots/4.jpeg" width="200"> | <img src="assets/screenshots/5.jpeg" width="200"> | <img src="assets/screenshots/6.jpeg" width="200"> |

| Home (List) | Edit Note | Home (List) |
|:---:|:---:|:---:|
| <img src="assets/screenshots/7.jpeg" width="200"> | <img src="assets/screenshots/8.jpeg" width="200"> | <img src="assets/screenshots/9.jpeg" width="200"> |

## 📈 Future Improvements
- [ ] **Offline Support:** Implement local database caching (e.g., Isar or Hive) for offline note access.
- [ ] **Search Functionality:** Add a search bar to filter notes by title or content.
- [ ] **Image Attachments:** Extend the `NoteEntity` to support image uploads to Supabase Storage.
- [ ] **Unit Tests:** Increase code coverage with comprehensive tests for Use Cases and Data Sources.
- [ ] **Dark Mode:** Implement a theme-switching mechanism using Riverpod.
