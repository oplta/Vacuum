import AppKit
import SwiftUI

class MenuBarManager: NSObject {
    private var statusItem: NSStatusItem!
    private var popover: NSPopover!
    
    override init() {
        super.init()
        setupMenuBar()
        setupPopover()
    }
    
    private func setupMenuBar() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "wind", accessibilityDescription: "Vacuum")
            button.action = #selector(togglePopover(_:))
            button.target = self
        }
    }
    
    private func setupPopover() {
        popover = NSPopover()
        popover.contentSize = NSSize(width: 320, height: 400)
        popover.behavior = .transient
        popover.animates = true
        
        // Create the SwiftUI view that provides the window contents.
        let contentView = PopoverView()
            .environmentObject(ThemeManager.shared)
        
        popover.contentViewController = NSHostingController(rootView: contentView)
        
        // Ensure the popover background is clear to allow our GlassView to work
        popover.contentViewController?.view.window?.backgroundColor = .clear
    }
    
    @objc private func togglePopover(_ sender: AnyObject?) {
        if let button = statusItem.button {
            if popover.isShown {
                popover.performClose(sender)
            } else {
                popover.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
                // Bring app to front so it has focus
                NSApp.activate(ignoringOtherApps: true)
            }
        }
    }
    
    func closePopover() {
        if popover.isShown {
            popover.performClose(nil)
        }
    }
}
