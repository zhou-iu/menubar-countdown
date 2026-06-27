# Menubar Countdown

A small plain countdown timer for the macOS menu bar. It is not a Pomodoro app and does not include ads, analytics, accounts, or paid features.

This project is a customized version of the original `MenubarTimer` app, built to keep the current countdown visible in the menu bar and keep common controls one click away.

## Features

- Menu-bar display: hourglass when idle, `HH:MM:SS` while counting down.
- Arbitrary countdown duration with hours, minutes, and seconds.
- Running menu actions: `暂停`, `停止`, `设置…`, `退出`.
- Pause and resume without losing the remaining time.
- Opening settings does not pause, stop, or reset the active countdown.
- Settings window is brought to the front when selected from the menu bar.
- Expiration alert through the system beep and a macOS notification.
- Menu-bar-only app (`LSUIElement`); it does not show a Dock icon.

## Sleep behavior

- If the screen is off or the Mac is locked but still awake, the countdown continues normally.
- If the Mac actually sleeps, for example after closing the lid, the app is suspended and cannot notify during sleep.
- After wake, the timer checks wall-clock time. If the countdown already expired, it moves to zero and alerts immediately.
- The app does not prevent system sleep.

## Requirements

- macOS 14 or later.
- Apple Silicon Mac for the included shell build path.
- Command Line Tools with `swiftc`.

The Xcode project is still included, but this customized workflow can build with the shell script and does not require full Xcode for normal local packaging.

## Build

From the repository root:

```sh
./script/build_and_run.sh --verify
```

The script:

1. Compiles the Swift sources with `swiftc`.
2. Builds `dist/MenubarTimer.app`.
3. Generates `AppIcon.icns`.
4. Writes the app `Info.plist`.
5. Ad-hoc signs the app.
6. Opens the app for verification.

Useful modes:

```sh
./script/build_and_run.sh          # build and run
./script/build_and_run.sh --verify # build, run, and check process launch
./script/build_and_run.sh --logs   # build, run, and stream app logs
./script/build_and_run.sh --debug  # build and launch lldb
```

## Install locally

After building, copy the app bundle into `/Applications`:

```sh
cp -R dist/MenubarTimer.app "/Applications/Menubar Countdown.app"
open "/Applications/Menubar Countdown.app"
```

If Launchpad does not refresh immediately, re-register the app:

```sh
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "/Applications/Menubar Countdown.app"
killall Dock
```

## Source layout

```text
MenubarTimer/
  MenubarTimerApp.swift      # App entry, menu-bar UI, settings-window fronting
  CountdownTimer.swift       # Countdown state, pause/resume, wall-clock ticking
  SettingsView.swift         # Duration picker and start action
  ExpirationNotifier.swift   # Notification permission and expiration alert
  CountdownIntents.swift     # App Intents integration
script/
  build_and_run.sh           # Shell-first local build/package/run workflow
  make_icns.py               # ICNS writer used when iconutil is unavailable
```

## Notes

- The bundle identifier is `com.jfallison.MenubarTimer`.
- The display name is `Menubar Countdown`.
- The current signing mode is ad-hoc signing for local use.
- For distribution to other Macs, use a Developer ID signing and notarization workflow.
