import SwiftUI

@main
struct MacPomodoroApp: App {
    @StateObject private var pomodoroTimer = PomodoroTimer()

    var body: some Scene {
        MenuBarExtra {
            PopoverView()
                .environmentObject(pomodoroTimer)
        } label: {
            Text(pomodoroTimer.menuBarLabel)
                .monospacedDigit()
        }
        .menuBarExtraStyle(.window)
    }
}
