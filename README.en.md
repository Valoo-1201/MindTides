<div align="center">

[Español](README.md) | **English**

<img src="MindTidesPlayground.swiftpm/Assets.xcassets/AppIcon.appiconset/MindTides.png" width="120" alt="MindTides icon" />

# MindTides

**Time and energy management for college students with ADHD**

Apple Swift Student Challenge project

![Swift](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-blue?logo=swift&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-17%2B-000000?logo=apple&logoColor=white)
![Swift Playgrounds](https://img.shields.io/badge/Swift%20Playgrounds-.swiftpm-orange)

</div>

---

## Overview

MindTides is an iOS app that helps college students, especially those with ADHD, organize their work without becoming overwhelmed. It is built around an ocean metaphor: energy and focus rise and fall like tides, and the app helps students make the most of their high-energy periods while respecting their need for rest.

Large tasks are broken down into short steps, the timer shows progress as a filling wave, and the journal records mood and energy levels to generate personalized recommendations.

## Screenshots

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/home.png" width="200" alt="Home screen" /><br /><b>Home</b></td>
    <td align="center"><img src="docs/screenshots/tasks.png" width="200" alt="Task list" /><br /><b>Tasks</b></td>
    <td align="center"><img src="docs/screenshots/timer-focus.png" width="200" alt="Timer in focus mode" /><br /><b>Timer: focus</b></td>
    <td align="center"><img src="docs/screenshots/timer-break.png" width="200" alt="Timer in break mode" /><br /><b>Timer: break</b></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/journal.png" width="200" alt="Daily reflection" /><br /><b>Daily reflection</b></td>
    <td align="center"><img src="docs/screenshots/journal-history.png" width="200" alt="Journal history" /><br /><b>Journal history</b></td>
    <td align="center"><img src="docs/screenshots/progress.png" width="200" alt="Progress" /><br /><b>Progress</b></td>
    <td></td>
  </tr>
</table>

## Features

### Home
- Personalized greeting and user profile sheet.
- Optimal Window: suggests the best time to work based on entries logged with high energy.
- Weekly progress indicator shown as an ocean whose level rises as tasks are completed.
- Personalized recommendation based on the most recent entry; for example, after a low-energy log it suggests a five-minute task.
- Shortcuts to the other sections.

### Tasks
- Progress bar of completed tasks.
- High or low priority, distinguished by color.
- Automatic breakdown into short steps based on the type of task. For reading or studying: scan headings, deep read of the first section, and summarize. For math or physics problems: list variables, apply the formula, and verify units.

### Timer
- Focus and break modes, with 15, 20, 25 or 30-minute sessions.
- Animated circular wave indicator: purple during focus and green during breaks.
- Messages based on the time of day (morning, afternoon or night).
- 4-7-8 breathing guide during breaks and a completed-sessions counter.

### Daily reflection
- Mood (happy, neutral or low) and energy level (high, medium or low) logging.
- Guided prompts: what worked well and what caused distraction.
- Entry history with color-coded tags.

### Progress
- The user's best time of day and percentage of tasks completed during the week.
- Performance-by-hour chart (focus and energy) built with Swift Charts.
- Quick fatigue and concentration log, automatically saved to the journal.
- Personalized recommendations based on logged data.

### Onboarding
Three welcome screens introduce the app's core concepts. On first launch, sample data is loaded so the app can be explored right away.

## Technologies

| Technology | Purpose |
|---|---|
| SwiftUI | Interface and animations |
| SwiftData | Local persistence of tasks, journal entries and profile |
| Swift Charts | Performance-by-hour chart |
| Swift Playgrounds (.swiftpm) | Project format for the Swift Student Challenge |

## Project structure

```
MindTidesPlayground.swiftpm/
├── MyApp.swift                 Entry point and SwiftData container
├── Package.swift
├── Start/                      Onboarding screens
├── Content & Home/             Navigation, home, progress indicator, profile and sample data
├── Tasks/                      Task model, cards, task creation and step breakdown
├── Timer/                      Timer, wave animation and time-of-day messages
├── Journal/                    Daily reflection and history
├── Progress/                   Best time, chart and recommendations
└── Assets.xcassets/            App icon
```

## Getting started

**Requirements**

- iPad or Mac with Swift Playgrounds 4.4 or later, or a Mac with Xcode 15 or later.
- iOS or iPadOS 17 or later (required by SwiftData).

**Steps**

1. Clone the repository:
   ```bash
   git clone https://github.com/Valoo-1201/MindTides.git
   ```
2. Open `MindTidesPlayground.swiftpm` in Swift Playgrounds or Xcode. Alternatively, unzip `MindTidesPlayground.swiftpm.zip`.
3. Select a simulator or device running iOS 17 or later and run the app.

## Author

Developed by [Valoo-1201](https://github.com/Valoo-1201) for the Apple Swift Student Challenge.
