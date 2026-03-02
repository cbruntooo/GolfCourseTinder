# GolfMatch - Golf Course Tinder

A Tinder-style iOS app where golfers match with each other to play at each other's golf courses. Swipe right on golfers whose courses you want to play, and if they swipe right on you too, it's a match — swap rounds and discover new courses.

## Features

- **Swipe to Match** — Tinder-style card swiping with drag gestures, rotation animation, and "PLAY"/"PASS" overlays
- **Golfer Profiles** — Name, age, handicap, bio, and home course details
- **Course Info** — See course name, city, state, and type (Private/Semi-Private/Public) for every golfer
- **Match Popup** — Animated match screen showing the course swap between you and your match
- **Matches & Chat** — View your matches, see new matches, and message them to arrange a round
- **Profile Management** — View/edit your profile, handicap, bio, and home course
- **Onboarding Flow** — Welcome screen, sign up/login, and 4-step profile setup wizard

## Screenshots

The app includes these screens:
1. **Welcome** — Logo, tagline ("Match. Play. Repeat."), feature highlights
2. **Sign Up / Login** — Account creation forms
3. **Profile Setup** — 4-step wizard (photo + name, golf details, home course, confirmation)
4. **Swipe View** — Card stack with golfer profiles to swipe through
5. **Matches** — New matches grid + conversation list
6. **Chat** — Message bubbles with course-swap banner
7. **Profile** — Your profile with stats, settings, and edit functionality

## Tech Stack

- **SwiftUI** — Native iOS UI framework
- **MVVM Architecture** — Models, ViewModels, and Views cleanly separated
- **iOS 17+** — Targets modern iPhones
- **XcodeGen** — Project generation from `project.yml`
- **Mock Data** — 12 sample golfer profiles with real course names (no backend required)

## Requirements

- **macOS** with [Xcode](https://apps.apple.com/app/xcode/id497799835) installed (free from the App Store)
- **XcodeGen** — Install via Homebrew: `brew install xcodegen`

## Getting Started

### 1. Clone the repo

```bash
git clone git@github.com:cbruntooo/GolfCourseTinder.git
cd GolfCourseTinder
```

### 2. Install XcodeGen (if you haven't already)

```bash
brew install xcodegen
```

### 3. Generate the Xcode project

```bash
xcodegen generate
```

This creates `GolfMatch.xcodeproj` from the `project.yml` configuration.

### 4. Open in Xcode

```bash
open GolfMatch.xcodeproj
```

### 5. Run on Simulator

1. Select an iPhone simulator from the device dropdown (e.g. iPhone 16 Pro)
2. Press **Cmd+R** to build and run
3. The app launches on the Welcome screen

**Or run from the command line:**

```bash
# Build
xcodebuild -project GolfMatch.xcodeproj -scheme GolfMatch -destination 'platform=iOS Simulator,name=iPhone 16 Pro' build

# Boot simulator, install, and launch
xcrun simctl boot "iPhone 16 Pro"
xcrun simctl install booted ~/Library/Developer/Xcode/DerivedData/GolfMatch-*/Build/Products/Debug-iphonesimulator/GolfMatch.app
xcrun simctl launch booted com.golfmatch.app
```

## Project Structure

```
GolfMatch/
├── GolfMatchApp.swift              # App entry point & AppState
├── Models/
│   ├── GolferProfile.swift         # Golfer data model
│   └── Match.swift                 # Match & ChatMessage models
├── Views/
│   ├── MainTabView.swift           # Tab bar (Discover, Matches, Profile)
│   ├── Onboarding/
│   │   ├── WelcomeView.swift       # Landing page
│   │   ├── LoginView.swift         # Sign in form
│   │   └── SignUpView.swift        # Create account form
│   ├── Swipe/
│   │   ├── SwipeView.swift         # Main swipe screen with card stack
│   │   └── GolferCardView.swift    # Individual golfer card
│   ├── Matches/
│   │   ├── MatchesListView.swift   # Matches + conversations list
│   │   └── MatchDetailView.swift   # Full match profile
│   ├── Chat/
│   │   └── ChatView.swift          # Messaging screen
│   ├── Profile/
│   │   ├── ProfileView.swift       # Your profile + settings
│   │   ├── EditProfileView.swift   # Edit bio/handicap
│   │   └── ProfileSetupView.swift  # First-time setup wizard
│   └── Components/
│       ├── CourseInfoBadge.swift    # Course name/location badge
│       └── HandicapBadge.swift     # Handicap display badge
├── ViewModels/
│   ├── SwipeViewModel.swift        # Swipe logic & match detection
│   ├── MatchesViewModel.swift      # Matches & messaging
│   └── ProfileViewModel.swift      # Profile editing
├── MockData/
│   └── MockData.swift              # 12 sample golfer profiles
├── Extensions/
│   └── Color+Theme.swift           # Green/gold golf color theme
├── Assets.xcassets/                # App icon & accent color
└── project.yml                     # XcodeGen project config
```

## Roadmap

Future phases planned:
- **Firebase Backend** — Authentication, Firestore database, Cloud Storage for photos
- **Real Photos** — Camera/photo library integration for profile pictures
- **Push Notifications** — Match alerts and message notifications
- **Location-Based Matching** — Filter golfers by distance
- **Tee Time Scheduling** — Built-in calendar to propose and confirm tee times
- **Handicap Verification** — Integration with GHIN/Golf Australia handicap systems
- **Premium Features** — Unlimited swipes, see who liked you, priority matching

## License

MIT
