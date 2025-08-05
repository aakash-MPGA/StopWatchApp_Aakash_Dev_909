# Stopwatch App

A fully functional custom stopwatch app built with SwiftUI for iOS, featuring comprehensive functionality, beautiful animations, and state persistence.

## Features

### Core Stopwatch Features ✅

- **Start/Stop Button**: Begin and pause the timer with smooth animations
- **Reset Button**: Clear the timer back to 00:00:00
- **Lap Functionality**: Record intermediate times while running
- **Scrollable Lap List**: Display laps in a clear, organized list with visual indicators

### Customization Options ✅

- **Digit Color**: Customize the color of the time display
- **Background Color**: Change the app's background color
- **Button Styles**: Customize button colors and shapes (Rounded, Circular, Capsule)

### State Persistence ✅

- **Current Time**: Saves and restores the current stopwatch time
- **Lap History**: Persists all recorded laps across app relaunches
- **Settings**: Remembers all customization preferences

### UI/UX Animations ✅

- **Smooth Start/Stop**: Animated transitions when starting and stopping
- **Pulsing Effect**: Visual feedback when the stopwatch is running
- **Lap Animations**: Smooth insertions and transitions for new laps
- **Button Feedback**: Haptic feedback and visual scaling for button interactions

### Additional Features

- **Status Indicator**: Visual indicator showing current state (Running/Stopped)
- **Fastest/Slowest Lap Highlighting**: Automatically highlights the fastest (green) and slowest (red) laps
- **Haptic Feedback**: Tactile feedback for all button interactions
- **Clean Architecture**: Well-structured code with proper separation of concerns

## Technical Implementation

### Architecture

- **MVVM Pattern**: Uses ObservableObject for state management
- **SwiftUI**: Modern declarative UI framework
- **Combine**: For reactive programming patterns
- **UserDefaults**: For data persistence

### Key Components

1. **StopwatchManager**: Core business logic and state management
2. **ContentView**: Main app interface with modular subviews
3. **TimeDisplayView**: Customizable time display with animations
4. **ControlButtonsView**: Interactive control buttons with haptic feedback
5. **LapListView**: Scrollable lap list with performance indicators
6. **SettingsView**: Comprehensive customization interface

### State Management

- Uses `@Published` properties for reactive UI updates
- Automatic state persistence with UserDefaults
- Proper memory management with weak references in timers

### Performance Optimizations

- LazyVStack for efficient lap list rendering
- Proper timer invalidation to prevent memory leaks
- Efficient animations with appropriate duration and easing

## Code Quality

- **Clean Code**: Well-documented with clear naming conventions
- **Modular Design**: Separated concerns into focused components
- **SwiftUI Best Practices**: Proper use of environment objects and state management
- **Error Handling**: Graceful handling of edge cases

## Usage

1. **Start the Stopwatch**: Tap the green play button
2. **Record Laps**: Tap "LAP" while the stopwatch is running
3. **Pause**: Tap the red pause button to stop timing
4. **Reset**: Tap "RESET" to clear all data
5. **Customize**: Tap the gear icon to access settings

## Requirements

- iOS 15.0+
- Xcode 13.0+
- Swift 5.5+

## Installation

1. Open `StopwatchApp.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run the project (⌘+R)

## Future Enhancements

- Split timing functionality
- Multiple stopwatch instances
- Export lap data
- Dark mode optimizations
- Accessibility improvements
- Widget support

---

Built with ❤️ using SwiftUI and modern iOS development practices. 