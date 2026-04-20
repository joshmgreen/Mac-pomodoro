# MacPomodoro

A minimal Pomodoro timer that lives in your Mac menu bar.

## Features

- **Menu bar timer** — countdown always visible, no dock icon
- **Standard Pomodoro intervals** — 25 min work / 5 min short break / 15 min long break
- **Session progress** — 4-dot indicator tracks your current pomodoro cycle
- **System notifications** — alerts when each session ends
- **Sound cue** — plays the macOS Glass chime on session completion
- **Keyboard shortcut** — spacebar to start/pause from the popover

## Requirements

- macOS 13.0 (Ventura) or later
- Xcode 15+ (to build from source)

## Build & Install

```sh
# Build release binary
make build

# Build and launch
make run

# Build and copy to /Applications
make install
```

The project uses [XcodeGen](https://github.com/yonaskolb/XcodeGen) to generate the `.xcodeproj`. To regenerate after editing `project.yml`:

```sh
make regen
```

## Usage

Click the timer in the menu bar to open the popover. Use **Start/Pause** (or spacebar) to control the timer and the **skip** button to advance to the next session early.

The cycle follows the standard Pomodoro technique: 4 work sessions, each followed by a short break, then a long break after the 4th session.

## Project Structure

```
MacPomodoro/
├── MacPomodoroApp.swift      # App entry point, MenuBarExtra setup
├── PomodoroTimer.swift       # Timer state machine and session logic
├── PopoverView.swift         # SwiftUI popover UI
├── NotificationManager.swift # UNUserNotificationCenter integration
└── SoundManager.swift        # NSSound chime on session end
```
