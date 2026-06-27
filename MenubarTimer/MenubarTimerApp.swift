import SwiftUI

@main
struct MenubarTimerApp: App {
    @State private var timer: CountdownTimer

    init() {
        let timer = CountdownTimer.shared
        timer.onExpire = {
            ExpirationNotifier.notify()
        }
        _timer = State(initialValue: timer)

        ExpirationNotifier.requestPermission()
    }
    
    var body: some Scene {
        MenuBarExtra {
            MenuContent()
                .environment(timer)
        } label: {
            MenuLabel()
                .environment(timer)
        }

        Window("Set Timer", id: "settings") {
            SettingsView()
                .environment(timer)
        }
        .windowResizability(.contentSize)
    }
}

struct MenuLabel: View {
    @Environment(CountdownTimer.self) private var timer

    var body: some View {
        if timer.isRunning {
            Text(timer.displayString)
                .monospacedDigit()
        } else {
            Image(systemName: "hourglass")
        }
    }
}

struct MenuContent: View {
    @Environment(CountdownTimer.self) private var timer
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        if timer.isRunning {
            Text(timer.displayString)
                .monospacedDigit()
            Divider()
            if timer.isPaused {
                Button("继续") {
                    timer.resume()
                }
            } else {
                Button("暂停") {
                    timer.pause()
                }
            }
            Button("停止") {
                timer.stop()
            }
        }
        Button("设置…") {
            showSettings()
        }
        .keyboardShortcut("s")
        Divider()
        Button("退出") {
            NSApplication.shared.terminate(nil)
        }
        .keyboardShortcut("q")
    }

    private func showSettings() {
        openWindow(id: "settings")
        bringSettingsToFront(attempt: 0)
    }

    private func bringSettingsToFront(attempt: Int) {
        let delays = [0.0, 0.05, 0.15, 0.30]
        guard attempt < delays.count else { return }

        DispatchQueue.main.asyncAfter(deadline: .now() + delays[attempt]) {
            NSApp.activate(ignoringOtherApps: true)

            if let window = NSApp.windows.first(where: { $0.title == "Set Timer" }) {
                window.collectionBehavior.insert(.moveToActiveSpace)
                window.makeKeyAndOrderFront(nil)
                window.orderFrontRegardless()
            } else {
                bringSettingsToFront(attempt: attempt + 1)
            }
        }
    }
}
