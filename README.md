# LetterMatch

An iOS app built with SwiftUI to help users practice letter recognition.

## What it is
- Shows two cards per round: one correct letter and one distractor.
- Tap the correct letter to score a point; background flashes green/red as feedback.
- Session ends at 5 points.
- Supports:
  - Standard practice (A–Z with randomized upper/lower case for the correct option)
  - Custom mode (pick a target letter and provide custom distractors)

## Key components
- LetterMatchApp.swift: App entry point; launches ContentView.
- ContentView.swift: Routes between the selection and practice screens. Manages:
  - Standard practice for a chosen letter
  - Custom practice with a user-specified target and distractors
- LetterSelectionView.swift: Grid of A–Z letters (using LetterCard). Includes a "Custom" card to open a configuration sheet.
- CustomLetterSheet.swift: Form to input a target letter and comma-separated distractors; starts a custom practice session.
- PracticeView.swift: Core game flow and logic:
  - Randomizes correct letter case in normal mode
  - Picks a distractor from either the full alphabet (normal) or provided list (custom)
  - Tracks score, provides feedback, and shows a finish screen (Practice Again / Back to Main Menu)
- LetterCard.swift: Reusable card for displaying a large letter (or the "Custom" label) with a tap handler.
- Assets.xcassets: App icon and color assets.

## Tech stack
- SwiftUI, no external dependencies.
- No persistence, networking, or audio.

## How to run
1) Open `LetterMatch.xcodeproj` in Xcode.
2) Select an iOS simulator or a connected device.
3) Press Run (Cmd+R).

## Typical usage flow
1) Launch app → LetterSelectionView grid appears.
2) Tap a letter to practice, or tap "Custom" to configure a target and distractors.
3) During practice, tap the correct letter; background flashes green/red.
4) Reach 5 points → Finish screen with options to practice again or return to main menu.

## Ideas for extension
- Adjustable difficulty (more than two options, timed rounds).
- Haptics/sounds and accessibility improvements (VoiceOver, larger hit targets, color-contrast settings).
- Persist progress or settings.
- Add unit/UI tests and CI.

