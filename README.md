# ActiveLy

<img src="Assets.xcassets/ImageIcon.imageset/AppIcon_ActiveLy3.png" alt="ActiveLy App Icon" width="96" />

**ActiveLy** is a native iOS prototype designed to help patients with **Diabetes Mellitus** systematically log and visualize their physical activities supporting self-management at home or during clinical stays and providing a structured basis for medical consultations.

Developed as part of the *App Entwicklung* course (SoSe 2026) in the **Digital Medicine (B.Sc.)** program at **Technische Hochschule Mittelhessen (THM)**.

**Documentation:** [Presentation (PDF)](docs/ActiveLy_Presentation.pdf) · [Pflichtenheft (PDF)](docs/Candrawati_Revision_Pflichtenheft_App_Entwicklung_ActiveLy.pdf)

---



## Background & Problem Statement
Regular physical activity improves insulin sensitivity in patients with Diabetes Mellitus, though this effect lasts roughly 24–72 hours. Manual activity logs are often unstructured or incomplete, making evidence-based therapy adjustments difficult during clinical follow-ups. ActiveLy addresses this gap with a structured, low-friction tracking workflow.

## Core Features
- **Activity Logging (UC1):** Structured input form for activity type, duration, and date with input validation (e.g., preventing negative durations).
- **User Management & Reminders (UC2):** Role-based access separation (*User* vs. *Admin* views) and customizable training notifications.
- **Progress Visualization (UC3):** Dashboard featuring an animated weekly progress ring, activity history, an in-app FAQ/help guide, and Light/Dark Mode support.

## Scope & Design Principles
- **Local-First Architecture:** Operates standalone on iOS (iOS 16.0+) without external server dependencies, ensuring data integrity and privacy via local persistence.
- **Clear Boundaries (Non-Goals):** Focused strictly on physical activity documentation and management—blood glucose tracking and real-time medical coaching are intentionally excluded.

## Tech Stack & Architecture
- **Architecture:** MVVM (Model-View-ViewModel) for clean separation between business logic and UI
- **UI Framework:** SwiftUI (aligned with Apple Human Interface Guidelines)
- **Persistence:** SwiftData (local storage with full CRUD operations)

## Future Roadmap
- Automated activity data sync via **Apple HealthKit**
- Usability testing with patients to refine workflows and accessibility
- Custom notification sounds and lightweight motivational features
