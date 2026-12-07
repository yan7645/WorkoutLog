import Foundation

/// Launch arguments used only by the automated App Store screenshot job on Codemagic
/// (`-screenshotMode YES -screenshotScreen <name>`). A normal launch never sets them.
///
/// In screenshot mode the app uses a throwaway in-memory database filled with demo
/// history, skips the health notice and opens straight on the requested screen.
enum ScreenshotMode {
    enum Screen: String {
        case routines, routine, workout, history, progress
    }

    static let isOn: Bool = CommandLine.arguments.contains("-screenshotMode")

    static let screen: Screen = {
        let args = CommandLine.arguments
        guard let index = args.firstIndex(of: "-screenshotScreen"), index + 1 < args.count else {
            return .routines
        }
        return Screen(rawValue: args[index + 1]) ?? .routines
    }()
}
