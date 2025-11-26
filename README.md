# 🌪️ Vacuum

<div align="center">

**Clean your macOS workspace with a single click**

[![Swift Version](https://img.shields.io/badge/Swift-5.8+-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-macOS%2013.0+-blue.svg)](https://www.apple.com/macos)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Version](https://img.shields.io/badge/Version-2.0.0-red.svg)](https://github.com/oplta/Vacuum/releases)

*A powerful menu bar utility for managing running applications on macOS*

[Features](#-features) • [Installation](#-installation) • [Usage](#-usage) • [Keyboard Shortcuts](#%EF%B8%8F-keyboard-shortcuts) • [What's New](#-whats-new-in-v200) • [Contributing](#-contributing)

</div>

---

## 📖 About

**Vacuum v2.0.0** is a lightweight yet powerful macOS menu bar application designed to help you keep your workspace clean and organized. With just a single click, you can quit multiple running applications, manage a safe list of protected apps, and use powerful keyboard shortcuts to boost your productivity.

### Why Vacuum?

- 🚀 **Lightning Fast**: Built with SwiftUI and AppKit for native performance
- 🎯 **Smart & Safe**: Automatically protects critical system apps (Finder, Dock, etc.)
- 🔍 **Instant Search**: Find and quit apps in milliseconds
- ⌨️ **Keyboard First**: Power user shortcuts for everything
- 🎨 **Beautiful UI**: Native macOS design with glassmorphism effects
- 🛡️ **Customizable**: Create your own safe list of apps to never quit

---

## ✨ Features

### 🎯 **Core Features**

- **One-Click Cleanup**: Select multiple apps and quit them all at once
- **Force Quit Support**: Stuck app? Right-click → Force Quit
- **Smart Safe List**: System-critical apps are automatically protected
- **Real-time Search**: Instantly filter running apps as you type
- **App Counter**: See how many apps are running at a glance

### 🎨 **User Experience**

- **Context Menu**: Right-click on any app for quick actions
  - Quit (normal termination)
  - Force Quit (forceful termination)
  - Add to Safe List (protect from accidental closure)
- **Toast Notifications**: Visual feedback for every action
  - ✅ Success: "3 apps cleaned"
  - ❌ Error: "Failed to quit: Safari"
  - ⚠️ Warning: "No apps selected"
  - ℹ️ Info: "App added to safe list"
- **Smooth Animations**: Spring-based transitions for a premium feel
- **Hover Effects**: Interactive UI elements respond to your cursor

### ⚙️ **Settings & Customization**

- **Launch at Login**: Start Vacuum automatically when you log in
- **Safe List Management**: Add/remove apps from your personal safe list
- **System Protection**: Critical apps (Finder, Dock) are always protected

### ⌨️ **Keyboard Shortcuts**

| Shortcut | Action |
|----------|--------|
| `⌘⇧C` | Clean selected apps |
| `⌘,` | Open settings |
| `ESC` | Close popover |

---

## 🎉 What's New in v2.0.0

### 🎨 **Complete UI/UX Redesign**

v2.0.0 brings a major visual overhaul with improved aesthetics and usability:

#### **Multi-Theme Support**
- 🌈 **3 Beautiful Themes**: Choose from Amber (warm), Blue (cool), or Purple (vibrant)
- 🎨 **Dynamic Theme System**: All UI elements adapt to your selected theme
- 💾 **Theme Persistence**: Your theme preference is saved automatically

#### **Modern Settings Window**
- 📑 **Tabbed Interface**: Clean 4-tab design (Appearance, General, Safe List, About)
- ✨ **Smooth Transitions**: Fluid animations between tabs with no jumping or flickering
- 🪟 **Modern Window Style**: Transparent title bar with floating traffic lights
- 📐 **Optimized Layout**: Perfect spacing and alignment throughout

#### **Enhanced Popover UI**
- 🎯 **Theme-Aware Colors**: All buttons, badges, and accents match your selected theme
- 🔄 **Real-time Updates**: Theme changes apply instantly across the entire app
- 💫 **Polished Animations**: Smoother transitions and micro-interactions

### 🛠️ **Technical Improvements**

- **Singleton Pattern**: `ThemeManager` and `SafeListManager` now use shared instances
- **Better State Management**: Improved SwiftUI `@ObservedObject` and `@StateObject` usage
- **Window Management**: Fixed empty window on launch issue
- **Memory Efficiency**: Optimized view hierarchy and reduced redundant renders

### 🐛 **Bug Fixes**

- ✅ Fixed tab bar jumping when switching between Settings tabs
- ✅ Resolved empty window appearing on app launch
- ✅ Fixed traffic light buttons overlapping with content
- ✅ Corrected theme not applying globally to all UI elements
- ✅ Fixed About tab layout causing settings inaccessibility

### 📊 **Version Comparison**

| Feature | v1.0.0 | v2.0.0 |
|---------|--------|--------|
| Themes | ❌ Single (Amber) | ✅ Three (Amber, Blue, Purple) |
| Settings UI | ❌ Basic | ✅ Modern tabbed interface |
| Theme Switching | ❌ Not available | ✅ Real-time, app-wide |
| Window Style | ❌ Standard | ✅ Modern transparent titlebar |
| Layout Issues | ⚠️ Some | ✅ All fixed |
| Empty Window on Launch | ⚠️ Yes | ✅ Fixed |



---

## 🎬 Screenshots

<div align="center">

### Main Interface
*Clean, minimal design with glassmorphism effects*

### Context Menu
*Quick access to Quit, Force Quit, and Safe List actions*

### Settings Window
*Manage launch preferences and safe list*

</div>

---

## 🚀 Installation

### Option 1: Build from Source (Recommended)

1. **Clone the repository**:
   ```bash
   git clone https://github.com/oplta/Vacuum.git
   cd Vacuum
   ```

2. **Build with Swift Package Manager**:
   ```bash
   swift build
   ```

3. **Run the app**:
   ```bash
   .build/debug/Vacuum
   ```

### Option 2: Xcode Project

1. Open `Package.swift` with Xcode
2. Select the `Vacuum` scheme
3. Press `⌘R` to build and run

### System Requirements

- macOS 13.0 (Ventura) or later
- Xcode 14.0+ (for building)
- Swift 5.8+

---

## 📱 Usage

### Getting Started

1. **Launch Vacuum**: The app appears in your menu bar with a wind icon 🌬️
2. **Click the icon**: View all running applications
3. **Select apps**: Check the apps you want to quit
4. **Click "Clean"**: Selected apps will be terminated gracefully

### Pro Tips

- **Search**: Start typing to filter apps instantly
- **Right-click**: Access Force Quit and Safe List options
- **Keyboard shortcuts**: Use `⌘⇧C` to clean selected apps
- **Safe list**: Add frequently used apps to prevent accidental closure

---

## 🏗️ Architecture

Vacuum is built with a clean MVVM architecture using modern Swift technologies:

### Project Structure

```
Vacuum/
├── App/
│   ├── VacuumApp.swift          # App entry point
│   ├── AppDelegate.swift        # App lifecycle
│   └── MenuBarManager.swift     # Menu bar integration
├── Models/
│   ├── RunningApp.swift         # App data model
│   └── SafeListManager.swift    # Safe list management
├── ViewModels/
│   └── AppListViewModel.swift   # Business logic
├── Views/
│   ├── PopoverView.swift        # Main popover UI
│   ├── AppRowView.swift         # App list item
│   ├── SettingsView.swift       # Settings window
│   └── ToastView.swift          # Toast notifications
└── Utilities/
    ├── GlassView.swift          # Glassmorphism effect
    ├── ToastManager.swift       # Toast state management
    └── KeyboardShortcutManager.swift  # Global shortcuts
```

### Technologies

- **SwiftUI**: Modern declarative UI framework
- **AppKit**: Native macOS functionality (NSWorkspace, NSRunningApplication)
- **Combine**: Reactive state management
- **UserDefaults**: Persistent storage for settings
- **NSEvent**: Global keyboard event monitoring

---

## 🛡️ Safety Features

Vacuum is designed with safety in mind:

- **System App Protection**: Critical apps like Finder and Dock cannot be quit
- **Safe List**: Create your own whitelist of apps to protect
- **Graceful Termination**: Apps are given time to save their state before quitting
- **Force Quit Option**: For unresponsive apps only (available via right-click)
- **Visual Feedback**: Clear notifications for every action

### Default Protected Apps

- Finder (`com.apple.finder`)
- Dock (`com.apple.dock`)
- Login Window (`com.apple.loginwindow`)
- System UI Server (`com.apple.systemuiserver`)
- Window Manager (`com.apple.WindowManager`)
- Control Center (`com.apple.controlcenter`)

---

## 🔮 Roadmap

### ✅ v2.0.0 (Released - November 2024)
- [x] Multi-theme support (Amber, Blue, Purple)
- [x] Modern tabbed Settings UI
- [x] Transparent titlebar window style
- [x] Real-time theme switching
- [x] Fixed all layout and UI bugs

### v2.1.0 (Planned)
- [ ] Custom app icon (currently using SF Symbols)
- [ ] Memory usage display for each app
- [ ] Quick profiles (Work, Gaming, etc.)
- [ ] Export/import safe list

### Future Ideas
- [ ] CPU usage monitoring
- [ ] Memory pressure warnings
- [ ] Idle app detection
- [ ] Scheduled auto-cleanup
- [ ] Statistics dashboard
- [ ] Multi-language support (Turkish, English, etc.)


---

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b feature/amazing-feature`
3. **Commit your changes**: `git commit -m 'Add amazing feature'`
4. **Push to the branch**: `git push origin feature/amazing-feature`
5. **Open a Pull Request**

### Development

```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/Vacuum.git

# Create a branch
git checkout -b feature/my-feature

# Make your changes and test
swift build
.build/debug/Vacuum

# Commit and push
git add .
git commit -m "Add my feature"
git push origin feature/my-feature
```

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- Built with ❤️ using Swift and SwiftUI
- Icons by [SF Symbols](https://developer.apple.com/sf-symbols/)
- Inspired by the need for a clean, efficient workspace

---

## 📞 Contact

- **GitHub**: [@oplta](https://github.com/oplta)
- **Issues**: [Report a bug](https://github.com/oplta/Vacuum/issues)
- **Discussions**: [Join the conversation](https://github.com/oplta/Vacuum/discussions)

---

<div align="center">

**⭐ If you find Vacuum useful, please consider giving it a star!**

Made with 🌪️ by [oplta](https://github.com/oplta)

*Keep your macOS workspace clean and organized!*

</div>

---

# 🇹🇷 Türkçe

<div align="center">

**macOS çalışma alanınızı tek tıkla temizleyin**

*Çalışan uygulamaları yönetmek için güçlü bir menü çubuğu aracı*

</div>

---

## 📖 Hakkında

**Vacuum v2.0.0**, macOS çalışma alanınızı temiz ve düzenli tutmanıza yardımcı olmak için tasarlanmış hafif ama güçlü bir menü çubuğu uygulamasıdır. Tek bir tıklamayla birden fazla çalışan uygulamayı kapatabilir, korumalı uygulamalar listesini yönetebilir ve üretkenliğinizi artırmak için güçlü klavye kısayollarını kullanabilirsiniz.

### Neden Vacuum?

- 🚀 **Hızlı**: SwiftUI ve AppKit ile native performans
- 🎯 **Akıllı ve Güvenli**: Kritik sistem uygulamalarını otomatik korur
- 🔍 **Anlık Arama**: Uygulamaları milisaniyeler içinde bulun
- ⌨️ **Klavye Odaklı**: Her şey için güçlü klavye kısayolları
- 🎨 **Güzel Arayüz**: Glassmorphism efektleriyle native macOS tasarımı
- 🛡️ **Özelleştirilebilir**: Asla kapatılmaması gereken uygulamalar için kendi listenizi oluşturun

---

## ✨ Özellikler

### 🎯 **Ana Özellikler**

- **Tek Tıkla Temizlik**: Birden fazla uygulamayı seçin ve hepsini aynı anda kapatın
- **Force Quit Desteği**: Uygulama kitlendi mi? Sağ tık → Force Quit
- **Akıllı Koruma Listesi**: Sistem açısından kritik uygulamalar otomatik korunur
- **Gerçek Zamanlı Arama**: Yazarken anında uygulama filtreleyin
- **Uygulama Sayacı**: Kaç uygulamanın çalıştığını bir bakışta görün

### 🎨 **Kullanıcı Deneyimi**

- **Sağ Tık Menüsü**: Herhangi bir uygulamaya sağ tıklayarak hızlı işlemler yapın
  - Quit (normal kapatma)
  - Force Quit (zorla kapatma)
  - Safe List'e Ekle (yanlışlıkla kapatmaya karşı koruma)
- **Toast Bildirimleri**: Her işlem için görsel geri bildirim
  - ✅ Başarılı: "3 uygulama temizlendi"
  - ❌ Hata: "Kapatılamadı: Safari"
  - ⚠️ Uyarı: "Uygulama seçilmedi"
  - ℹ️ Bilgi: "Uygulama koruma listesine eklendi"
- **Akıcı Animasyonlar**: Premium his için yay tabanlı geçişler
- **Hover Efektleri**: Etkileşimli UI öğeleri imlecinize tepki verir

### ⚙️ **Ayarlar ve Özelleştirme**

- **Otomatik Başlat**: Sisteme giriş yaptığınızda Vacuum'u otomatik başlatın
- **Koruma Listesi Yönetimi**: Kişisel koruma listenize uygulama ekleyin/çıkarın
- **Sistem Koruması**: Kritik uygulamalar (Finder, Dock) her zaman korunur

### ⌨️ **Klavye Kısayolları**

| Kısayol | İşlem |
|---------|-------|
| `⌘⇧C` | Seçili uygulamaları temizle |
| `⌘,` | Ayarları aç |
| `ESC` | Popover'ı kapat |

---

## 🚀 Kurulum

### Seçenek 1: Kaynaktan Derle (Önerilen)

1. **Repository'yi klonlayın**:
   ```bash
   git clone https://github.com/oplta/Vacuum.git
   cd Vacuum
   ```

2. **Swift Package Manager ile derleyin**:
   ```bash
   swift build
   ```

3. **Uygulamayı çalıştırın**:
   ```bash
   .build/debug/Vacuum
   ```

### Sistem Gereksinimleri

- macOS 13.0 (Ventura) veya üzeri
- Xcode 14.0+ (derleme için)
- Swift 5.8+

---

## 📱 Kullanım

### Başlarken

1. **Vacuum'u başlatın**: Uygulama menü çubuğunuzda rüzgar ikonu 🌬️ ile görünür
2. **İkona tıklayın**: Tüm çalışan uygulamaları görün
3. **Uygulamaları seçin**: Kapatmak istediğiniz uygulamaları işaretleyin
4. **"Clean" butonuna tıklayın**: Seçili uygulamalar düzgün bir şekilde sonlandırılır

### İpuçları

- **Arama**: Uygulamaları anında filtrelemek için yazmaya başlayın
- **Sağ tık**: Force Quit ve Safe List seçeneklerine erişin
- **Klavye kısayolları**: Seçili uygulamaları temizlemek için `⌘⇧C` kullanın
- **Koruma listesi**: Sık kullandığınız uygulamaları yanlışlıkla kapatmayı önlemek için ekleyin

---

<div align="center">

**⭐ Vacuum'u faydalı buluyorsanız, lütfen yıldız vermeyi düşünün!**

🌪️ ile yapıldı - [oplta](https://github.com/oplta) tarafından

*macOS çalışma alanınızı temiz ve düzenli tutun!*

</div>
