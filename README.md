# Vacuum

A lightweight macOS menu-bar tool that “cleans” the workspace by allowing the user to quickly quit active applications.

## Project Structure

The project is structured as a Swift Package, which can be opened directly in Xcode.

```
Vacuum/
├── Package.swift       # SPM Configuration
├── Icon.svg            # App Icon Concept
└── Sources/
    ├── App/
    │   ├── VacuumApp.swift      # Entry Point
    │   ├── AppDelegate.swift    # App Lifecycle
    │   └── MenuBarManager.swift # Status Bar & Popover Logic
    ├── Models/
    │   └── RunningApp.swift     # Data Model
    ├── ViewModels/
    │   └── AppListViewModel.swift # Business Logic
    ├── Views/
    │   ├── PopoverView.swift    # Main UI
    │   ├── AppRowView.swift     # List Item
    │   └── SettingsView.swift   # Settings Window
    └── Utilities/
        └── GlassView.swift      # Visual Effects
```

## How to Build and Run

### Option 1: Open with Xcode (Recommended)

1.  Open Xcode.
2.  Select **File > Open...**
3.  Navigate to the `Vacuum` folder and click **Open**.
4.  Xcode will detect the `Package.swift` and set up the project.
5.  Select the `Vacuum` scheme in the top toolbar.
6.  Press **Cmd + R** to build and run.

### Option 2: Create a Native Xcode Project (For App Store Distribution)

If you want to configure capabilities (like App Sandbox, Hardened Runtime) or set a custom App Icon easily:

1.  Open Xcode and create a new project (**File > New > Project**).
2.  Choose **macOS > App**.
3.  Product Name: `Vacuum`.
4.  Interface: **SwiftUI**.
5.  Language: **Swift**.
6.  Create the project.
7.  Delete the default `VacuumApp.swift` and `ContentView.swift`.
8.  Drag the `Sources` folder from this generated project into your new Xcode project.
9.  Ensure all files are added to the "Vacuum" target.
10. In `Info.plist`, set "Application is agent (UIElement)" to **YES** to hide the dock icon.
11. Build and Run.

## Features

*   **Menu Bar Item**: Click the wind icon to open the app list.
*   **Clean Workspace**: Select apps and click "Clean" to quit them.
*   **Safe List**: System apps are automatically hidden.
*   **Glassmorphism**: Native macOS visual effects.
*   **Launch at Login**: Configurable in Settings.

## Requirements

*   macOS 13.0 (Ventura) or later.
*   Xcode 14.0 or later.
