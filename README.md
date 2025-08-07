# 📸 Instagram Stories-like Feature

This project implements an Instagram-style Stories feature with persistent states, gesture interactions, and infinite pagination. It includes both a **Story List Screen** and a **Story View Screen**, mirroring real-world UX patterns found in social apps.

---

## 🧩 Features

### 1. **Story List Screen**
- Displays a scrollable horizontal list of story thumbnails.
- Infinite scrolling (pagination): supports an unlimited number of stories (mock data can repeat).
- Stories are visually differentiated as:
  - **Unseen** (e.g., bold ring)
  - **Seen** (e.g., dimmed or grey ring)

### 2. **Story View Screen**
- Tap on a story to enter fullscreen **Story Viewer** mode.
- Navigate between stories with swipe gestures (left/right).
- Like/Unlike button per story (heart icon-style).
- Visual cues for:
  - Current story position (like Instagram’s top bar progress)
  - Liked state (filled/outlined heart)
- Tap gestures:
  - Tap right: next story
  - Tap left: previous story
  - Swipe down or close button: dismiss to list

---

## 📱 App States

### Story State
- `seen: Bool` — True if the user has opened this story
- `liked: Bool` — True if the user has liked this story

### Story Interaction
- Upon viewing, story state is set to `seen`
- Like/unlike toggles are saved in real-time

---

## 💾 Persistence

- All seen/liked states are persisted across app sessions using:
  - `UserDefaults` for local storage (or CoreData for scale)
  - Data is keyed by unique `storyId`
- On app launch, state is restored for all stories

---

## 🚀 Optional Enhancements (Future Scope)
- Auto-play next story after a timer
- Background preloading of upcoming stories
- Avatar/profile image on each story thumbnail
- Server-driven stories (replace mock data with API)

---

## 🛠️ Tech Stack (iOS)
- Swift / SwiftUI or UIKit
- Combine (for reactive updates)
- UserDefaults / CoreData (for persistence)
- MVVM architecture
