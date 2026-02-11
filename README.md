# 📊 Productivity Dashboard – UIKit (Dark & Light Mode)

A modern **iOS productivity dashboard** built using **UIKit**, featuring **dynamic Dark/Light mode support**, **interactive premium feature cards**, and a **pixel-accurate UI** inspired by real-world apps.

---

## ✨ Features

### 🌓 Dark & Light Mode (Dynamic)

* Fully supports **system-wide appearance changes**
* Uses **dynamic `UIColor` providers**
* Automatically updates UI when mode changes from **SceneDelegate / system settings**

### 📈 Usage Overview

* **Daily Usage Card**
* **Focus Time Card**
* **Block Apps Card** with overlapping app icons

### 🔐 Settings

* Set Lock row with proper chevron alignment
* Clean, reusable `SettingsRowView`

### 💎 Premium Features Section

* 4 Premium feature cards:

  * Lofi Mode
  * Focus Cycle
  * Fitness Unlock (ACTIVE & glowing)
  * Social Paywall
* **Tap interaction**
* Only **one active feature at a time**
* Smooth glow animation using Core Animation

### 📞 Help Section

* “Need help?” support block
* Contact Us CTA button

---

## 🛠 Tech Stack

* **Language:** Swift
* **UI Framework:** UIKit
* **Architecture:** View-based (clean & modular)
* **Layout:** Auto Layout (programmatic)
* **Animations:** Core Animation
* **Theme Handling:** Dynamic `UIColor` + SceneDelegate

---

## 📂 Project Structure

```
📦 Dashboard
 ┣ 📜 DashboardViewController.swift
 ┣ 📜 InfoCardView.swift
 ┣ 📜 BlockAppsCardView.swift
 ┣ 📜 SettingsRowView.swift
 ┣ 📜 PremiumFeatureRowView.swift
 ┣ 📜 AppColors.swift
 ┣ 📜 SceneDelegate.swift
```

---

## 🎨 Design System

All colors are centralized using **dynamic color providers**.

```swift
UIColor { trait in
    trait.userInterfaceStyle == .dark ? darkColor : lightColor
}
```

This ensures:

* Automatic UI updates
* No manual refresh required
* Consistent design across the app

---

## 🌗 Dark / Light Mode Handling

### SceneDelegate

```swift
window.overrideUserInterfaceStyle = .unspecified
```

* `.light` → Force Light Mode
* `.dark` → Force Dark Mode
* `.unspecified` → Follow system settings

---

## 🧠 Key Concepts Used

* `UIScrollView` with dynamic content size
* Reusable custom UI components
* `UITapGestureRecognizer` for interaction
* Core Animation for glow effects
* Dynamic theming using `traitCollection`

---

## 📸 Screenshots

| Light Mode             | Dark Mode            |
| ---------------------- | -------------------- |
| Clean white background | True dark UI         |
| Soft grey cards        | Elevated dark cards  |
| Subtle shadows         | Visible glow effects |

*(Add screenshots here if you want)*

---

## 🚀 How to Run

1. Clone the repository
2. Open `.xcodeproj` in Xcode
3. Run on iPhone Simulator (iOS 15+ recommended)
4. Toggle Dark/Light mode from:

   * Simulator → Settings → Appearance
   * Or `SceneDelegate`

---

## 🎯 Why This Project Matters (For Interviews)

* Shows **strong UIKit fundamentals**
* Demonstrates **real-world UI thinking**
* Covers **Dark Mode implementation properly**
* Uses **clean, reusable components**
* Avoids Storyboards (industry-preferred)

---

## 🧑‍💻 Author

**Abhishek Singh**
iOS Developer | UIKit | Swift
Focused on building clean, scalable mobile UIs

---
