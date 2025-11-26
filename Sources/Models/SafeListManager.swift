import Foundation
import AppKit

class SafeListManager: ObservableObject {
    @Published var safeList: Set<String>
    
    private let userDefaultsKey = "VacuumSafeList"
    
    // Default system apps that should never be quit
    private let defaultSafeList: Set<String> = [
        "com.apple.finder",
        "com.apple.dock",
        "com.apple.loginwindow",
        "com.apple.systemuiserver",
        "com.apple.WindowManager",
        "com.apple.controlcenter",
        Bundle.main.bundleIdentifier ?? "Vacuum" // Don't kill self
    ]
    
    static let shared = SafeListManager()
    
    private init() {
        // Load from UserDefaults or use default list
        if let saved = UserDefaults.standard.array(forKey: userDefaultsKey) as? [String] {
            self.safeList = Set(saved).union(defaultSafeList)
        } else {
            self.safeList = defaultSafeList
        }
    }
    
    func add(_ bundleIdentifier: String) {
        safeList.insert(bundleIdentifier)
        save()
    }
    
    func remove(_ bundleIdentifier: String) {
        // Don't allow removing default safe list items
        guard !defaultSafeList.contains(bundleIdentifier) else { return }
        safeList.remove(bundleIdentifier)
        save()
    }
    
    func contains(_ bundleIdentifier: String) -> Bool {
        return safeList.contains(bundleIdentifier)
    }
    
    func isDefaultSafeApp(_ bundleIdentifier: String) -> Bool {
        return defaultSafeList.contains(bundleIdentifier)
    }
    
    func getUserAddedApps() -> [String] {
        return Array(safeList.subtracting(defaultSafeList)).sorted()
    }
    
    private func save() {
        UserDefaults.standard.set(Array(safeList), forKey: userDefaultsKey)
    }
}
