import AppKit
import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate {
    var menuBarManager: MenuBarManager?
    var keyboardShortcutManager: KeyboardShortcutManager?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        // Initialize the menu bar manager
        menuBarManager = MenuBarManager()
        
        // Hide the dock icon since this is a menu bar app
        NSApp.setActivationPolicy(.accessory)
        
        // Setup keyboard shortcuts
        setupKeyboardShortcuts()
        
        // Listen for settings window open request
        NotificationCenter.default.addObserver(
            forName: .openSettings,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.openSettingsWindow()
        }
    }
    
    private func setupKeyboardShortcuts() {
        keyboardShortcutManager = KeyboardShortcutManager()
        
        keyboardShortcutManager?.onCleanSelected = {
            NotificationCenter.default.post(name: .cleanSelectedApps, object: nil)
        }
        
        keyboardShortcutManager?.onOpenSettings = { [weak self] in
            self?.openSettingsWindow()
        }
        
        keyboardShortcutManager?.onClosePopover = { [weak self] in
            self?.menuBarManager?.closePopover()
        }
        
        keyboardShortcutManager?.startMonitoring()
    }
    
    private var settingsWindow: NSWindow?
    
    @objc func openSettingsWindow() {
        if let window = settingsWindow {
            window.makeKeyAndOrderFront(nil)
            NSApp.activate(ignoringOtherApps: true)
            return
        }
        
        // Create SettingsView with ThemeManager injection
        let settingsView = SettingsView()
            .environmentObject(ThemeManager.shared)
        let hosting = NSHostingController(rootView: settingsView)
        let window = NSWindow(contentViewController: hosting)
        window.title = "Vacuum Settings"
        window.setContentSize(NSSize(width: 600, height: 500))
        window.styleMask = [.titled, .closable, .miniaturizable, .fullSizeContentView]
        window.titlebarAppearsTransparent = true
        window.titleVisibility = .hidden
        window.center()
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
        self.settingsWindow = window
    }
}

// Notification names
extension Notification.Name {
    static let cleanSelectedApps = Notification.Name("cleanSelectedApps")
}
