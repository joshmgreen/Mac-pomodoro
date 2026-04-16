import AppKit

final class SoundManager {
    func playChime() {
        NSSound(named: .init("Glass"))?.play()
    }
}
