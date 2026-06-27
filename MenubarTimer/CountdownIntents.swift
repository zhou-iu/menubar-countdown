//
//  CountdownIntents.swift
//  MenubarTimer
//
//  Created by Jack Allison on 5/9/26.
//

import AppIntents

struct StartCountdownIntent: AppIntent {
    static var title: LocalizedStringResource = "Start Countdown"
    static var description = IntentDescription(
        "Starts the menu bar countdown timer for the specified duration."
    )
    static var openAppWhenRun: Bool = true

    @Parameter(title: "Hours", default: 0)
    var hours: Int

    @Parameter(title: "Minutes", default: 0)
    var minutes: Int

    @Parameter(title: "Seconds", default: 0)
    var seconds: Int

    static var parameterSummary: some ParameterSummary {
        Summary("Start countdown: \(\.$hours)h \(\.$minutes)m \(\.$seconds)s")
    }

    func perform() async throws -> some IntentResult {
        let total = hours * 3600 + minutes * 60 + seconds
        guard total > 0 else {
            throw IntentError.invalidDuration
        }
        await MainActor.run {
            CountdownTimer.shared.start(duration: total)
        }
        return .result()
    }
}

struct StopCountdownIntent: AppIntent {
    static var title: LocalizedStringResource = "Stop Countdown"
    static var description = IntentDescription("Stops the menu bar countdown timer.")

    func perform() async throws -> some IntentResult {
        await MainActor.run {
            CountdownTimer.shared.stop()
        }
        return .result()
    }
}

enum IntentError: Error, LocalizedError {
    case invalidDuration

    var errorDescription: String? {
        switch self {
        case .invalidDuration:
            return "Duration must be greater than zero."
        }
    }
}

struct MenubarTimerShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: StartCountdownIntent(),
            phrases: [
                "Start countdown in \(.applicationName)",
                "Start a timer in \(.applicationName)",
            ],
            shortTitle: "Start Countdown",
            systemImageName: "hourglass"
        )
        AppShortcut(
            intent: StopCountdownIntent(),
            phrases: [
                "Stop countdown in \(.applicationName)",
                "Cancel timer in \(.applicationName)",
            ],
            shortTitle: "Stop Countdown",
            systemImageName: "stop.circle"
        )
    }
}
