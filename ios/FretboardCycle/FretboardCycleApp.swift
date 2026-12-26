import SwiftUI
import AVFoundation

@main
struct FretboardCycleApp: App {
    @Environment(\.scenePhase) private var scenePhase

    init() {
        configureAudioSession()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .onChange(of: scenePhase) { newPhase in
                    if newPhase == .active {
                        configureAudioSession()
                    }
                }
        }
    }

    /// Configures iOS audio playback so guitar audio works even when the iPhone hardware mute switch is enabled.
    private func configureAudioSession() {
        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try session.setActive(true)
        } catch {
            // Keep app responsive even if audio session activation is deferred by iOS.
        }
    }
}
