import SwiftUI

/// Health & safety notice. Shown once on first launch (the user must tap
/// "I Understand" to continue) and always readable from Settings.
struct HealthDisclaimerView: View {
    /// When set, the screen is the first-launch gate and shows the accept button.
    var onAccept: (() -> Void)?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Image(systemName: "heart.text.square.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(.tint)
                    .frame(maxWidth: .infinity)
                    .padding(.top, onAccept == nil ? 8 : 40)

                Text("Before you start")
                    .font(.largeTitle.bold())

                point("figure.strengthtraining.traditional",
                      "Workout Log helps you record your training. It is not medical advice and is not a substitute for a doctor, physiotherapist or qualified coach.")
                point("stethoscope",
                      "Talk to a doctor before starting a new exercise program, especially if you have a health condition, an injury, are pregnant, or haven't trained in a while.")
                point("exclamationmark.triangle",
                      "Weight suggestions are simple rules based on what you logged. Only lift what you can handle with good form, and stop if you feel pain, dizziness or shortness of breath.")
                point("hand.raised",
                      "You exercise at your own risk. The developer is not responsible for any injury or health problem that may result from using this app.")
                point("lock.shield",
                      "Your data stays on this iPhone. The app has no accounts and collects nothing.")
            }
            .padding(24)
        }
        .safeAreaInset(edge: .bottom) {
            if let onAccept {
                Button(action: onAccept) {
                    Text("I Understand")
                        .font(.title3.bold())
                        .frame(maxWidth: .infinity, minHeight: 56)
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal, 24)
                .padding(.bottom, 12)
                .background(.bar)
            }
        }
        .navigationTitle(onAccept == nil ? "Health & Safety" : "")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func point(_ symbol: String, _ text: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: symbol)
                .font(.title3)
                .foregroundStyle(.tint)
                .frame(width: 30)
            Text(text)
                .font(.body)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

/// Shows the health notice until it has been accepted once, then the app.
struct LaunchGate: View {
    @AppStorage(SettingsKey.acceptedHealthNotice) private var accepted = false

    var body: some View {
        if ScreenshotMode.isOn {
            switch ScreenshotMode.screen {
            case .routine, .progress: ScreenshotRootView()
            default: RootView()
            }
        } else if accepted {
            RootView()
        } else {
            HealthDisclaimerView { accepted = true }
        }
    }
}
