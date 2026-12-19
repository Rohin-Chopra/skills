---
name: iphone-app
description: Build a native iPhone app on a Mac and get it running on the user's own phone, starting from nothing. Covers installing Homebrew, Xcode and XcodeGen, creating a SwiftUI app, running it in the simulator, signing with a free Apple Account and installing over a cable. Use this whenever someone wants to make an iPhone or iOS app, put an app on their phone, set up Xcode, try an app idea on a real device without paying for the Apple Developer Program, or fix signing, "Untrusted Developer", Developer Mode or expired-app problems, even if they have never coded and do not mention Xcode or Swift.
---

# iPhone app

Take someone from an idea to their own app open on their own iPhone. Assume they may have never opened Xcode. You do the coding and run the commands. They do only what Apple requires a person to do: passwords, sign-ins and taps on the phone.

The scripts are in `scripts/` next to this file. Call them by full path.

| Script | What it does |
| --- | --- |
| `doctor.sh` | Read-only check of what the Mac still needs, with the fix for each item |
| `new-app.sh "My App" [folder]` | Creates a working SwiftUI app |
| `run-sim.sh <app> [--sim name] [--screenshot file.png]` | Builds and opens it in the simulator |
| `run-phone.sh <app> [--device name] [--team ID]` | Builds, signs, installs and opens it on the iPhone |
| `make-icon.swift <letters> <hex> <out.png>` | Draws a simple icon. Run with `xcrun swift` |

## How to work with the user

- Give one manual step at a time, say what they should see, and wait for them to confirm. A list of ten steps loses beginners.
- Never ask for their Apple Account or Mac password, and never run `sudo` for them. They type passwords into Apple's windows or their own Terminal.
- Explain a term the first time it matters ("the simulator is a pretend iPhone on your Mac").
- Downloads are the slow part. Start Xcode first, and agree on what the app should do while it downloads.

## 1. Set up the Mac

Run `doctor.sh`. Fix the `FAIL` lines from the top, then run it again until it says `Ready to build`. The `TODO` lines under "real iPhone" can wait until step 4.

**Homebrew** installs developer tools. Its installer asks for the Mac password, so the user runs it in the Terminal app (Cmd+Space, type Terminal):

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Tell them the password stays invisible while they type. The account must be an administrator of the Mac. When it ends it prints "Next steps" with commands that make `brew` available in new Terminal windows; they should run those too.

**XcodeGen** creates the Xcode project from a short text file. You can run this one: `brew install xcodegen`. If your shell cannot find `brew` yet, use `/opt/homebrew/bin/brew` (Apple silicon) or `/usr/local/bin/brew` (Intel).

**Xcode** is Apple's free app for building apps. Open its App Store page with `open 'macappstore://apps.apple.com/app/id497799835'`. The user clicks Get and signs in. It is a very large download. Afterwards they open Xcode once, accept the licence and, if it offers platforms, tick iOS.

**iOS platform**, if doctor still reports it missing: run the `xcodebuild -downloadPlatform iOS` command doctor prints, in the background. Phone builds need it too, not just the simulator.

## 2. Create the app

Ask what the app should do and settle on a small first version: one to three screens that are useful alone. Then:

```sh
new-app.sh "Water Log" ~/Projects
```

In the new folder:

- `WaterLog/` holds the Swift code. Any file added here becomes part of the app.
- `App.xcconfig` holds the name, bundle ID, version and permission messages.
- `project.yml` defines the project. `WaterLog.xcodeproj` is generated from it, so changes made in Xcode's project editor are lost.

Write the app in SwiftUI. Keep data on the phone with SwiftData or `UserDefaults` unless they need a server: that means no accounts, no hosting and no cost. Before using the camera, location, microphone or similar, add its message in `App.xcconfig`, because iOS closes an app that asks without one. Never put a secret API key in the app, since anyone with the app can extract it.

Run `git init` and commit when the first version works, so there is a way back.

## 3. Run it in the simulator

```sh
run-sim.sh ~/Projects/WaterLog --screenshot /tmp/app.png
```

Look at the screenshot yourself before telling the user it works: a successful build can still show a blank or broken screen. If the app quits at launch, `xcrun simctl launch --console-pty booted <bundle-id>` shows why. Repeat until the first version does what they asked.

## 4. Put it on the iPhone

Steps 1 to 3 are needed only once.

1. **Sign in to Xcode.** Xcode > Settings > Accounts > + > Apple Account. A normal free account works.
2. **Connect the phone.** Plug it in, unlock it, tap Trust and enter the passcode.
3. **Turn on Developer Mode.** On the phone: Settings > Privacy & Security > Developer Mode (near the bottom), then restart, unlock and confirm. If it is missing, keep the phone plugged in, open Xcode > Window > Devices and Simulators, and look again.
4. **Install.** With the phone unlocked:

   ```sh
   run-phone.sh ~/Projects/WaterLog
   ```

   macOS may ask to use a key in the keychain. The user enters their Mac password and clicks Always Allow.
5. **Trust the developer.** The first time, iOS blocks the app. On the phone, with internet: Settings > General > VPN & Device Management > their Apple Account > Trust. Then tap the app's icon.

After each change, run `run-phone.sh` again. App data stays. Once paired, the phone usually also works without the cable on the same Wi-Fi.

## Tell them about the free account

Say this before they rely on the app:

- **It stops opening after 7 days.** Running `run-phone.sh` again renews it and keeps the data. Deleting the app deletes the data.
- **Apple limits free accounts** to about 3 of these apps on a phone at once and about 10 new bundle IDs a week. Keep the bundle ID the app was created with.
- **Some features need the paid Apple Developer Program**, including push notifications, iCloud sync, Sign in with Apple, TestFlight and the App Store. Local notifications, widgets and HealthKit work on a free account.

The same project carries over if they pay later.

## When something fails

| What you see | What to do |
| --- | --- |
| `requires Xcode, but active developer directory is ... CommandLineTools` | The scripts handle this. For your own commands, first `export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer` |
| `brew: command not found` after installing | Use the full path above, or open a new Terminal window |
| `No Account for Team` or `No signing certificate` | The Xcode sign-in expired or is missing. Redo step 4.1 |
| `Failed to register bundle identifier` | Someone else has that ID. Change `PRODUCT_BUNDLE_IDENTIFIER` in `App.xcconfig` |
| `Maximum number of App IDs` | The weekly limit. Wait, or reuse an existing app's ID |
| `does not support the ... capability` | That feature needs the paid program. Remove it or find a free alternative |
| Developer Mode error | Step 4.3 |
| `Untrusted Developer` | Step 4.5 |
| Phone not found | Use a cable that carries data, unlock the phone, tap Trust, try another port |
| Xcode does not support the phone's iOS version | Update Xcode. A new iOS needs a matching Xcode |
| App opened last week, not today | The 7 days are up. Run `run-phone.sh` again |
| `cannot find 'X' in scope` in Xcode after a `git pull` | Run `xcodegen generate` in the app folder |

For any other build error, read the log in the app's `build/` folder and fix the first error. Later ones are often caused by it.
