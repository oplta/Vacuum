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
        
        keyboardShortcutManager?.onCleanSelected = { [weak self] in
            // Trigger clean action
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
    
    @objc func openSettingsWindow() {
        // Open the settings window
        if let url = URL(string: "vacuum://settings") {
            NSWorkspace.shared.open(url)
        }
        
        // Alternative: Use WindowGroup directly
        for window in NSApp.windows {
            if window.identifier?.rawValue == "settings" {
                window.makeKeyAndOrderFront(nil)
                NSApp.activate(ignoringOtherApps: true)
                return
            }
        }
        
        // If no window found, open a new one
        NSApp.sendAction(Selector(("newWindowForTab:")), to: nil, from: nil)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if let window = NSApp.windows.last {
                window.identifier = NSUserInterfaceItemIdentifier("settings")
                window.title = "Vacuum Settings"
                window.makeKeyAndOrderFront(nil)
                NSApp.activate(ignoringOtherApps: true)
            }
        }
    }
}

// Notification names
extension Notification.Name {
    static let cleanSelectedApps = Notification.Name("cleanSelectedApps")
}
