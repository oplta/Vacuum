import Foundation
import AppKit

struct RunningApp: Identifiable, Hashable {
    let id: pid_t
    let name: String
    let icon: NSImage?
    let bundleIdentifier: String
    let instance: NSRunningApplication
    
    var isSelected: Bool
    
    init(app: NSRunningApplication, isSelected: Bool = false) {
        self.id = app.processIdentifier
        self.name = app.localizedName ?? "Unknown App"
        self.icon = app.icon
        self.bundleIdentifier = app.bundleIdentifier ?? ""
        self.instance = app
        self.isSelected = isSelected
    }
    
    func quit() -> Bool {
        return instance.terminate()
    }
    
    func forceQuit() -> Bool {
        return instance.forceTerminate()
    }
    
    // Hashable conformance for SwiftUI lists
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func == (lhs: RunningApp, rhs: RunningApp) -> Bool {
        return lhs.id == rhs.id
    }
}
