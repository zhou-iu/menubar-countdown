//
//  ExpirationNotifier.swift
//  MenubarTimer
//
//  Created by Jack Allison on 5/9/26.
//

import AppKit
import UserNotifications

enum ExpirationNotifier {
    static func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, error in
            if let error {
                print("Notification permission error: \(error)")
            }
        }
    }

    static func notify() {
        NSSound.beep()

        let content = UNMutableNotificationContent()
        content.title = "Timer Finished"
        content.body = "Your countdown has reached zero."
        content.sound = .default

        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: nil
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error {
                print("Notification error: \(error)")
            }
        }
    }
}
