import AppKit
import Carbon

class KeyboardShortcutManager {
    private var eventMonitor: Any?
    
    var onCleanSelected: (() -> Void)?
    var onOpenSettings: (() -> Void)?
    var onClosePopover: (() -> Void)?
    
    func startMonitoring() {
        eventMonitor = NSEvent.addLocalMonitorForEvents(matching: .keyDown) { [weak self] event in
            return self?.handleKeyEvent(event) ?? event
        }
    }
    
    func stopMonitoring() {
        if let monitor = eventMonitor {
            NSEvent.removeMonitor(monitor)
            eventMonitor = nil
        }
    }
    
    private func handleKeyEvent(_ event: NSEvent) -> NSEvent? {
        let modifierFlags = event.modifierFlags.intersection(.deviceIndependentFlagsMask)
        
        // ⌘⇧C - Clean selected apps
        if modifierFlags == [.command, .shift] && event.charactersIgnoringModifiers == "c" {
            onCleanSelected?()
            return nil // Consume the event
        }
        
        // ⌘, - Open settings
        if modifierFlags == .command && event.charactersIgnoringModifiers == "," {
            onOpenSettings?()
            return nil
        }
        
        // ESC - Close popover
        if event.keyCode == kVK_Escape {
            onClosePopover?()
            return nil
        }
        
        return event
    }
    
    deinit {
        stopMonitoring()
    }
}
