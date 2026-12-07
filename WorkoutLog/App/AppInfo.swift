import Foundation

/// Public web pages linked from Settings and from the App Store listing.
/// They are served by GitHub Pages from the `docs/` folder of the repository.
enum AppInfo {
    static let privacyPolicyURL = URL(string: "https://yan7645.github.io/WorkoutLog/privacy.html")!
    static let supportURL = URL(string: "https://yan7645.github.io/WorkoutLog/support.html")!
}
