import SwiftUI
import SwiftData

/// Opens a single screen directly for the screenshot job when that screen
/// is not simply a tab (a routine's detail page or an exercise's progress chart).
struct ScreenshotRootView: View {
    @Query(sort: \Routine.sortIndex) private var routines: [Routine]
    @Query private var exercises: [Exercise]

    var body: some View {
        NavigationStack {
            switch ScreenshotMode.screen {
            case .progress:
                if let bench = exercises.first(where: { $0.name == "Bench Press" }) {
                    ExerciseProgressView(exercise: bench)
                }
            default:
                if let push = routines.first {
                    RoutineDetailView(routine: push)
                }
            }
        }
    }
}
