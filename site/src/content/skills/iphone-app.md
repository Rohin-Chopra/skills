---
name: iPhone app
summary: Say what you want. Claude builds it and puts it on your own iPhone. You don't need to know how to code.
status: ready
colour: red
art: phone
order: 1
needsShort: You need a Mac with 50 GB free, an iPhone and its cable, and a paid Claude plan. The first setup is slow.
ideaLabel: I want an iPhone app that
ideaExample: counts the glasses of water I drink
goal: make an iPhone app and put it on my own phone
needs:
  - item: A Mac
    note: With roughly 50 GB free. Windows won't work, because Apple's tools only run on a Mac.
  - item: An iPhone and its cable
    note: The cable has to carry data, not just power.
  - item: The Claude app and a paid Claude plan
    note: The part of Claude that builds things isn't in the free plan.
  - item: An Apple Account
    note: Your normal free one. You don't need to pay for Apple's developer program.
steps:
  - title: Set up your Mac
    text: Claude checks what's missing, then walks you through installing Homebrew and Xcode, Apple's free app for making apps. Xcode is a very big download, so this is the slow part. You only do it once.
    you: Type your Mac password and click Install.
  - title: Say what it should do
    text: You agree on a small first version. Claude writes all the code.
    you: Describe your idea in your own words.
  - title: Try it on your Mac
    text: The app opens in a pretend iPhone on your screen. Claude checks it too, and changes whatever you don't like.
    you: Tap around and say what to change.
  - title: Put it on your iPhone
    text: Plug in your phone. Claude installs the app, and it sits on your home screen with the others.
    you: Sign in to your Apple Account, tap Trust, and turn on Developer Mode.
limits:
  - With a free Apple Account, the app stops opening after 7 days. Ask Claude to install it again and it carries on, with your data still there.
  - It's on your phone only. Putting it in the App Store needs Apple's paid developer program.
  - Push notifications and iCloud sync also need the paid program.
---
