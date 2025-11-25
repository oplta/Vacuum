import SwiftUI
import ServiceManagement

struct SettingsView: View {
    @AppStorage("launchAtLogin") private var launchAtLogin = false
    
    var body: some View {
        TabView {
            GeneralSettingsView()
                .tabItem {
                    Label("General", systemImage: "gear")
                }
            
            SafeListSettingsView()
                .tabItem {
                    Label("Safe List", systemImage: "shield")
                }
            
            AboutSettingsView()
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }
        }
        .frame(width: 500, height: 350)
        .padding()
    }
}

struct GeneralSettingsView: View {
    @AppStorage("launchAtLogin") private var launchAtLogin = false
    
    var body: some View {
        Form {
            Section {
                Toggle("Launch at Login", isOn: $launchAtLogin)
                    .onChange(of: launchAtLogin) { newValue in
                        if #available(macOS 13.0, *) {
                            do {
                                if newValue {
                                    try SMAppService.mainApp.register()
                                } else {
                                    try SMAppService.mainApp.unregister()
                                }
                            } catch {
                                print("Failed to update launch at login: \(error)")
                            }
                        }
                    }
                
                Text("Automatically start Vacuum when you log in.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
    }
}

struct SafeListSettingsView: View {
    @StateObject private var safeListManager = SafeListManager()
    @State private var showingAddSheet = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Safe List")
                .font(.headline)
            
            Text("Apps in the safe list will never appear in the cleanup list.")
                .font(.caption)
                .foregroundColor(.secondary)
            
            Divider()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    let userAddedApps = safeListManager.getUserAddedApps()
                    
                    if userAddedApps.isEmpty {
                        Text("No custom apps in safe list")
                            .foregroundColor(.secondary)
                            .padding(.top, 20)
                    } else {
                        ForEach(userAddedApps, id: \.self) { bundleId in
                            HStack {
                                Image(systemName: "shield.fill")
                                    .foregroundColor(.blue)
                                Text(bundleId)
                                    .font(.system(size: 12, design: .monospaced))
                                
                                Spacer()
                                
                                Button(action: {
                                    safeListManager.remove(bundleId)
                                }) {
                                    Image(systemName: "trash")
                                        .foregroundColor(.red)
                                }
                                .buttonStyle(.plain)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            
            Text("System apps (Finder, Dock, etc.) are always protected and cannot be removed.")
                .font(.caption2)
                .foregroundColor(.secondary)
                .padding(.top, 8)
        }
        .padding()
    }
}

struct AboutSettingsView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "wind")
                .font(.system(size: 48))
                .foregroundColor(.blue)
            
            Text("Vacuum")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Version 1.0.0")
                .font(.caption)
                .foregroundColor(.secondary)
            
            Text("A lightweight utility to keep your workspace clean.")
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Spacer()
        }
        .padding()
    }
}
