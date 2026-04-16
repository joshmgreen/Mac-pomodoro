import SwiftUI

struct PopoverView: View {
    @EnvironmentObject var timer: PomodoroTimer

    var body: some View {
        VStack(spacing: 14) {
            // Phase label
            Text(timer.phase.label)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .tracking(1.5)

            // Countdown
            Text(timer.menuBarLabel)
                .font(.system(size: 52, weight: .thin, design: .monospaced))
                .monospacedDigit()

            // Session progress dots
            HStack(spacing: 7) {
                ForEach(timer.progressDots.indices, id: \.self) { i in
                    Circle()
                        .fill(timer.progressDots[i] ? Color.red : Color.secondary.opacity(0.25))
                        .frame(width: 9, height: 9)
                }
                Text(timer.sessionLabel)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                    .padding(.leading, 2)
            }

            // Controls
            HStack(spacing: 10) {
                Button(action: toggleStartPause) {
                    Label(
                        timer.state == .running ? "Pause" : "Start",
                        systemImage: timer.state == .running ? "pause.fill" : "play.fill"
                    )
                    .frame(minWidth: 80)
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                .keyboardShortcut(.space, modifiers: [])

                Button(action: timer.skip) {
                    Image(systemName: "forward.end.fill")
                }
                .buttonStyle(.bordered)
                .help("Skip to next session")
            }

            Divider()

            Button("Quit MacPomodoro") {
                NSApplication.shared.terminate(nil)
            }
            .buttonStyle(.plain)
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 18)
        .frame(width: 240)
    }

    private func toggleStartPause() {
        if timer.state == .running {
            timer.pause()
        } else {
            timer.start()
        }
    }
}
