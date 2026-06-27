//
//  CountdownTimer.swift
//  MenubarTimer
//
//  Created by Jack Allison on 5/9/26.
//

import Foundation
import Observation

@Observable
final class CountdownTimer {
    static let shared = CountdownTimer()
    private(set) var isRunning: Bool = false
    private(set) var isPaused: Bool = false
    private(set) var remainingSeconds: Int = 0
    
    private var endDate: Date?
    private var tickTimer: Timer?
    
    var onExpire: (() -> Void)?
    
    var displayString: String {
        let total = max(remainingSeconds, 0)
        let h = total / 3600
        let m = (total % 3600) / 60
        let s = total % 60
        return String(format: "%02d:%02d:%02d", h, m, s)
    }
    
    func start(duration seconds: Int) {
        stop()
        endDate = Date().addingTimeInterval(TimeInterval(seconds))
        remainingSeconds = seconds
        isRunning = true
        isPaused = false
        scheduleTickTimer()
    }

    func pause() {
        guard isRunning, !isPaused else { return }
        if let endDate {
            remainingSeconds = max(Int(endDate.timeIntervalSinceNow.rounded()), 0)
        }
        tickTimer?.invalidate()
        tickTimer = nil
        endDate = nil
        isPaused = true
    }

    func resume() {
        guard isRunning, isPaused, remainingSeconds > 0 else { return }
        endDate = Date().addingTimeInterval(TimeInterval(remainingSeconds))
        isPaused = false
        scheduleTickTimer()
    }
    
    func stop() {
        tickTimer?.invalidate()
        tickTimer = nil
        isRunning = false
        isPaused = false
        endDate = nil
        remainingSeconds = 0
    }

    private func scheduleTickTimer() {
        tickTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }
    
    private func tick() {
        guard let endDate else { return }
        let remaining = Int(endDate.timeIntervalSinceNow.rounded())
        remainingSeconds = max(remaining, 0)
        if remaining <= 0 {
            stop()
            onExpire?()
        }
    }
}
