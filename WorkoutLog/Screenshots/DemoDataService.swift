import Foundation
import SwiftData

/// Fills the in-memory screenshot database with seven weeks of realistic training,
/// so the App Store screenshots show history, charts and the overload banner.
@MainActor
enum DemoDataService {

    /// Starting weights in kg for the sample exercises.
    private static let baseWeights: [String: Double] = [
        "Bench Press": 60, "Overhead Press": 40, "Incline Dumbbell Press": 22, "Lateral Raise": 8,
        "Triceps Pushdown": 25, "Lat Pulldown": 55, "Barbell Row": 60, "Seated Cable Row": 50,
        "Face Pull": 20, "Dumbbell Curl": 12, "Squat": 80, "Romanian Deadlift": 70,
        "Leg Press": 140, "Leg Curl": 40, "Calf Raise": 60
    ]

    static func seed(context: ModelContext) {
        UserDefaults.standard.set(true, forKey: SettingsKey.didSeedSampleData)
        SampleDataService.seed(context: context)

        let routines = ((try? context.fetch(FetchDescriptor<Routine>())) ?? [])
            .sorted { $0.sortIndex < $1.sortIndex }
        guard routines.count >= 3 else { return }

        let calendar = Calendar.current
        let today = calendar.startOfDay(for: .now)
        let sessionCount = 24 // 8 rounds of Push / Pull / Legs, one every two days

        for i in 0..<sessionCount {
            let routine = routines[i % 3]
            let round = i / 3                    // 0...7
            let daysAgo = (sessionCount - i) * 2 - 1
            guard let day = calendar.date(byAdding: .day, value: -daysAgo, to: today) else { continue }
            let start = day.addingTimeInterval(18 * 3600 + Double((i * 7) % 30) * 60)
            let minutes = 52 + (i * 5) % 18

            let session = WorkoutSession(
                routineName: routine.name, routineID: routine.id,
                startedAt: start, endedAt: start.addingTimeInterval(Double(minutes) * 60),
                isFinished: true
            )
            context.insert(session)

            for (index, exercise) in routine.exercises.enumerated() {
                let entry = WorkoutExercise(sortIndex: index, exerciseName: exercise.name)
                context.insert(entry)
                entry.exercise = exercise
                session.entries.append(entry)

                // Even rounds: a new, heavier weight with reps just short of the top.
                // Odd rounds: top of the rep range on every set (so the next round adds weight).
                let base = baseWeights[exercise.name] ?? 20
                let weight = base + 2.5 * Double(round / 2)
                for position in 0..<max(1, exercise.targetSets) {
                    let reps = round % 2 == 1
                        ? exercise.repMax
                        : max(exercise.repMin, exercise.repMax - 1 - position)
                    let set = WorkoutSet(
                        position: position, weightKg: weight, reps: reps, isCompleted: true,
                        completedAt: start.addingTimeInterval(Double(index * 12 + position * 3) * 60)
                    )
                    context.insert(set)
                    entry.sets.append(set)
                }
            }
        }
        WorkoutService.save(context)

        if ScreenshotMode.screen == .workout, let push = routines.first {
            let session = WorkoutService.start(routine: push, context: context)
            // Tick off the first two sets of the second exercise so the screen looks "in use".
            if session.orderedEntries.count > 1 {
                for set in session.orderedEntries[1].orderedSets.prefix(2) {
                    set.isCompleted = true
                    set.completedAt = .now
                }
            }
            WorkoutService.save(context)
        }
    }
}
