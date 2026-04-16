import UserNotifications

final class NotificationManager {

    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }

    func sendSessionEndNotification(nextPhase: Phase) {
        let content = UNMutableNotificationContent()
        content.title = title(for: nextPhase)
        content.body = body(for: nextPhase)
        content.sound = .default

        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: nil
        )
        UNUserNotificationCenter.current().add(request)
    }

    private func title(for phase: Phase) -> String {
        switch phase {
        case .work:        return "Break's over — time to focus"
        case .shortBreak:  return "Work session complete!"
        case .longBreak:   return "Work session complete!"
        }
    }

    private func body(for phase: Phase) -> String {
        switch phase {
        case .work:        return "Press Start when you're ready."
        case .shortBreak:  return "Take a short break. Press Start when ready."
        case .longBreak:   return "Take a long break — you've earned it."
        }
    }
}
