import Foundation
import AppKit
import Combine

class AppListViewModel: ObservableObject {
    @Published var apps: [RunningApp] = []
    @Published var isLoading: Bool = false
    @Published var searchText: String = ""
    @Published var errorMessage: String?
    
    let toastManager = ToastManager()
    let safeListManager = SafeListManager.shared
    
    var filteredApps: [RunningApp] {
        if searchText.isEmpty {
            return apps
        }
        return apps.filter { app in
            app.name.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    init() {
        fetchApps()
        startMonitoring()
    }
    
    func fetchApps() {
        isLoading = true
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            guard let self = self else { return }
            
            let runningApps = NSWorkspace.shared.runningApplications
                .filter { app in
                    // Filter for regular apps (activation policy is regular)
                    app.activationPolicy == .regular &&
                    // Check if it has a bundle ID and is not in safe list
                    !self.safeListManager.contains(app.bundleIdentifier ?? "")
                }
                .map { RunningApp(app: $0) }
                .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
            
            DispatchQueue.main.async {
                self.apps = runningApps
                self.isLoading = false
            }
        }
    }
    
    func toggleSelection(for app: RunningApp) {
        if let index = apps.firstIndex(where: { $0.id == app.id }) {
            apps[index].isSelected.toggle()
        }
    }
    
    func quitSelected() {
        let appsToQuit = apps.filter { $0.isSelected }
        
        guard !appsToQuit.isEmpty else {
            toastManager.show("No apps selected", type: .warning)
            return
        }
        
        var successCount = 0
        var failedApps: [String] = []
        
        for app in appsToQuit {
            if app.quit() {
                successCount += 1
            } else {
                failedApps.append(app.name)
            }
        }
        
        // Show feedback
        if failedApps.isEmpty {
            toastManager.show("\(successCount) app\(successCount == 1 ? "" : "s") cleaned", type: .success)
        } else {
            toastManager.show("Failed to quit: \(failedApps.joined(separator: ", "))", type: .error)
        }
        
        // Refresh list after a short delay to allow apps to close
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.fetchApps()
        }
    }
    
    func forceQuit(_ app: RunningApp) {
        if app.forceQuit() {
            toastManager.show("\(app.name) force quit", type: .success)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                self.fetchApps()
            }
        } else {
            toastManager.show("Failed to force quit \(app.name)", type: .error)
        }
    }
    
    func selectAll() {
        for index in apps.indices {
            apps[index].isSelected = true
        }
    }
    
    func deselectAll() {
        for index in apps.indices {
            apps[index].isSelected = false
        }
    }
    
    func quitAll() {
        selectAll()
        quitSelected()
    }
    
    private func startMonitoring() {
        // Observe app launch/terminate events to auto-refresh
        NSWorkspace.shared.notificationCenter.addObserver(
            forName: NSWorkspace.didTerminateApplicationNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.fetchApps()
        }
        
        NSWorkspace.shared.notificationCenter.addObserver(
            forName: NSWorkspace.didLaunchApplicationNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.fetchApps()
        }
    }
}
