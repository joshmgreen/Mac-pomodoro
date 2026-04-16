import Foundation

enum Phase {
    case work
    case shortBreak
    case longBreak

    var duration: TimeInterval {
        switch self {
        case .work:        return 25 * 60
        case .shortBreak:  return  5 * 60
        case .longBreak:   return 15 * 60
        }
    }

    var label: String {
        switch self {
        case .work:        return "WORK SESSION"
        case .shortBreak:  return "SHORT BREAK"
        case .longBreak:   return "LONG BREAK"
        }
    }
}

enum TimerState {
    case idle
    case running
    case paused
}

@MainActor
final class PomodoroTimer: ObservableObject {

    @Published private(set) var phase: Phase = .work
    @Published private(set) var state: TimerState = .idle
    @Published private(set) var timeRemaining: TimeInterval = Phase.work.duration
    @Published private(set) var completedWorkSessions: Int = 0

    private var timer: Timer?
    private let sound = SoundManager()
    private let notifications = NotificationManager()

    init() {
        notifications.requestPermission()
    }

    // MARK: - Controls

    func start() {
        guard state != .running else { return }
        state = .running
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            Task { @MainActor in self?.tick() }
        }
        RunLoop.main.add(timer!, forMode: .common)
    }

    func pause() {
        guard state == .running else { return }
        state = .paused
        timer?.invalidate()
        timer = nil
    }

    func skip() {
        timer?.invalidate()
        timer = nil
        advancePhase()
    }

    // MARK: - Private

    private func tick() {
        timeRemaining -= 1
        if timeRemaining <= 0 {
            sessionCompleted()
        }
    }

    private func sessionCompleted() {
        timer?.invalidate()
        timer = nil
        sound.playChime()
        advancePhase()
        notifications.sendSessionEndNotification(nextPhase: phase)
        state = .idle
    }

    private func advancePhase() {
        switch phase {
        case .work:
            completedWorkSessions += 1
            if completedWorkSessions >= 4 {
                phase = .longBreak
                completedWorkSessions = 0
            } else {
                phase = .shortBreak
            }
        case .shortBreak, .longBreak:
            phase = .work
        }
        timeRemaining = phase.duration
        state = .idle
    }

    // MARK: - Derived UI State

    var menuBarLabel: String {
        let total = Int(timeRemaining)
        let m = total / 60
        let s = total % 60
        return String(format: "%02d:%02d", m, s)
    }

    /// 4 dots: filled = completed or currently active work session
    var progressDots: [Bool] {
        (0..<4).map { i in
            switch phase {
            case .work:
                // sessions 0..<completedWorkSessions are done; completedWorkSessions is current (active)
                return i < completedWorkSessions || i == completedWorkSessions
            case .shortBreak, .longBreak:
                return i < completedWorkSessions
            }
        }
    }

    var sessionLabel: String {
        switch phase {
        case .work:
            return "\(completedWorkSessions + 1) of 4"
        case .shortBreak, .longBreak:
            return "\(completedWorkSessions) of 4"
        }
    }
}
