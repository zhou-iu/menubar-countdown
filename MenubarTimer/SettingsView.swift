//
//  SettingsView.swift
//  MenubarTimer
//
//  Created by Jack Allison on 5/9/26.
//

import SwiftUI

struct SettingsView: View {
    @Environment(CountdownTimer.self) private var timer
    @Environment(\.dismissWindow) private var dismissWindow
    
    @AppStorage("hours") private var hours: Int = 0
    @AppStorage("minutes") private var minutes: Int = 25
    @AppStorage("seconds") private var seconds: Int = 0
    
    private var totalSeconds: Int {
        hours * 3600 + minutes * 60 + seconds
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Set Countdown")
                .font(.title2)
                .bold()
            
            Grid(alignment: .trailing, horizontalSpacing: 12, verticalSpacing: 8) {
                GridRow {
                    Text("Hours")
                    HStack(spacing: 4) {
                        TextField("", value: $hours, format: .number)
                            .textFieldStyle(.roundedBorder)
                            .frame(width: 50)
                            .multilineTextAlignment(.trailing)
                        Stepper("", value: $hours, in: 0...23)
                            .labelsHidden()
                    }
                }
                GridRow {
                    Text("Minutes")
                    HStack(spacing: 4) {
                        TextField("", value: $minutes, format: .number)
                            .textFieldStyle(.roundedBorder)
                            .frame(width: 50)
                            .multilineTextAlignment(.trailing)
                        Stepper("", value: $minutes, in: 0...59)
                            .labelsHidden()
                    }
                }
                GridRow {
                    Text("Seconds")
                    HStack(spacing: 4) {
                        TextField("", value: $seconds, format: .number)
                            .textFieldStyle(.roundedBorder)
                            .frame(width: 50)
                            .multilineTextAlignment(.trailing)
                        Stepper("", value: $seconds, in: 0...59)
                            .labelsHidden()
                    }
                }
            }
        }
        
        HStack {
            Spacer()
            Button("Cancel") {
                dismissWindow (id: "settings")
            }
            .keyboardShortcut(.cancelAction)
            Button("Start") {
                timer.start(duration: totalSeconds)
                dismissWindow(id: "settings")
            }
            .keyboardShortcut(.defaultAction)
            .disabled(totalSeconds == 0)
        }
        .padding(20)
        .frame(width: 260)
    }
}
