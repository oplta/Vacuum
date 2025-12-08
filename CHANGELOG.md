# Changelog

All notable changes to Vacuum will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.1] - 2024-12-03

### Improvements
- 🎨 **Updated App Icon**: New high-resolution app icon with modern design
- ✨ **Enhanced Visual Quality**: Improved icon clarity across all sizes (16x16 to 1024x1024)
- 💎 **Premium Aesthetics**: Modern glassmorphic effects with vibrant amber/orange gradient
- 🔧 **Technical**: All icon assets regenerated from 1024x1024 master using optimized scaling

## [1.0.0] - 2024-11-29

### Initial App Store Release

This is the first public release of Vacuum for the Mac App Store.

#### ✨ Features
- **One-Click App Cleanup**: Select and quit multiple running applications at once
- **Smart Safe List**: Automatically protects critical system apps (Finder, Dock, etc.)
- **Multi-Theme Support**: Choose from three beautiful themes (Amber, Blue, Purple)
- **Real-Time Search**: Instantly filter running apps as you type
- **Context Menu Actions**:
  - Quit (graceful termination)
  - Force Quit (forceful termination)
  - Add to Safe List
- **Toast Notifications**: Visual feedback for all actions
- **Keyboard Shortcuts**:
  - `⌘⇧C` - Clean selected apps
  - `⌘,` - Open settings
  - `ESC` - Close popover

#### 🎨 User Interface
- Modern glassmorphism design
- Tabbed Settings window (Appearance, General, Safe List, About)
- Smooth animations and transitions
- Hover effects on interactive elements
- Native macOS look and feel

#### ⚙️ Settings
- Launch at Login support (macOS 13.0+)
- Theme customization (Amber, Blue, Purple)
- Safe List management
- Notification preferences
- Confirm before quit option

#### 🛡️ Safety & Privacy
- App Sandbox enabled
- No data collection or analytics
- All operations are local
- Hardened Runtime for security
- Default protection for critical system apps

#### 🔧 Technical
- Built with SwiftUI and AppKit
- MVVM architecture
- macOS 13.0+ compatibility
- Swift 5.8+
- Universal Binary (Apple Silicon + Intel)

---

## Development Versions (Pre-Release)

### [2.0.1] - Internal Testing
- Faster toast notifications (2s duration)
- Improved close button functionality
- Enhanced accessibility features

### [2.0.0] - Internal Testing
- Multi-theme system implementation
- Modern tabbed Settings UI
- Transparent titlebar window style
- Real-time theme switching
- Fixed layout issues

### [1.0.0-beta] - Initial Development
- Core app functionality
- Basic UI implementation
- Safe list feature
- Keyboard shortcuts

---

## Versioning Note

For App Store submission, we're releasing as **1.0.0** to follow standard practice for initial public releases, even though internal development reached 2.0.x versions.

---

[1.0.1]: https://github.com/oplta/Vacuum/releases/tag/v1.0.1
[1.0.0]: https://github.com/oplta/Vacuum/releases/tag/v1.0.0
