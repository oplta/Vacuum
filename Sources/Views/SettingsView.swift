import SwiftUI
import ServiceManagement

// MARK: - Constants
private enum Constants {
    static let githubURL = "https://github.com/oplta/Vacuum"
    static let version = "2.0.0"
    static let windowMinWidth: CGFloat = 600
    static let windowMinHeight: CGFloat = 500
    static let animationDuration: Double = 0.25
}

struct SettingsView: View {
    @StateObject private var themeManager = ThemeManager.shared
    @State private var selectedTab: SettingsTab = .appearance
    
    enum SettingsTab: String, CaseIterable, Identifiable {
        case appearance, general, safeList, about
        var id: String { rawValue }
        var title: String {
            switch self {
            case .appearance: return "Appearance"
            case .general: return "General"
            case .safeList: return "Safe List"
            case .about: return "About"
            }
        }
        var systemImage: String {
            switch self {
            case .appearance: return "paintbrush.fill"
            case .general: return "gear"
            case .safeList: return "shield.fill"
            case .about: return "info.circle.fill"
            }
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Picker("Settings", selection: $selectedTab) {
                    ForEach(SettingsTab.allCases) { tab in
                        Label(tab.title, systemImage: tab.systemImage)
                            .tag(tab)
                    }
                }
                .pickerStyle(.segmented)
                .tint(themeManager.currentTheme.primaryColor)
                .accessibilityLabel("Settings tabs")
            }
            .padding(.horizontal, 24)
            .padding(.top, 18)
            .padding(.bottom, 12)
            
            Divider()
            
            // Optimized: switch yerine ZStack kullanımı
            Group {
                switch selectedTab {
                case .appearance:
                    AppearanceSettingsView()
                        .environmentObject(themeManager)
                case .general:
                    GeneralSettingsView()
                case .safeList:
                    SafeListSettingsView()
                case .about:
                    AboutSettingsView()
                }
            }
            .transition(.move(edge: .trailing).combined(with: .opacity))
            .animation(.easeInOut(duration: Constants.animationDuration), value: selectedTab)
        }
        .frame(width: Constants.windowMinWidth, height: Constants.windowMinHeight, alignment: .top)
    }
}

// MARK: - Appearance Settings
struct AppearanceSettingsView: View {
    @EnvironmentObject var themeManager: ThemeManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Header
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "paintbrush.fill")
                        .font(.title2)
                        .foregroundColor(themeManager.currentTheme.primaryColor)
                    Text("Appearance")
                        .font(.title2)
                        .fontWeight(.bold)
                }
                
                Text("Customize the look and feel of Vacuum")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Divider()
            
            // Theme Selection
            VStack(alignment: .leading, spacing: 12) {
                Text("Color Theme")
                    .font(.headline)
                
                HStack(spacing: 16) {
                    ForEach(AppTheme.allCases) { theme in
                        ThemeCard(
                            theme: theme,
                            isSelected: themeManager.currentTheme == theme,
                            action: {
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                    themeManager.currentTheme = theme
                                    
                                    // Haptic feedback (macOS 10.14+)
                                    if #available(macOS 10.14, *) {
                                        NSHapticFeedbackManager.defaultPerformer.perform(
                                            .levelChange,
                                            performanceTime: .default
                                        )
                                    }
                                }
                            }
                        )
                    }
                }
            }
            
            Spacer()
        }
        .padding(24)
    }
}

struct ThemeCard: View {
    let theme: AppTheme
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 12) {
                // Icon
                ZStack {
                    Circle()
                        .fill(theme.primaryColor.opacity(0.2))
                        .frame(width: 60, height: 60)
                    
                    Image(systemName: theme.icon)
                        .font(.system(size: 28, weight: .medium))
                        .foregroundColor(theme.primaryColor)
                }
                
                // Theme name
                Text(theme.rawValue)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.primary)
                
                // Selected indicator
                if isSelected {
                    HStack(spacing: 4) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 12))
                        Text("Active")
                            .font(.system(size: 11, weight: .medium))
                    }
                    .foregroundColor(theme.primaryColor)
                } else {
                    Text("Select")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.secondary)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? theme.primaryColor.opacity(0.1) : Color(nsColor: .controlBackgroundColor))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? theme.primaryColor : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Theme: \(theme.rawValue)")
        .accessibilityHint(isSelected ? "Currently selected" : "Double tap to select this theme")
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
    }
}

// MARK: - General Settings
struct GeneralSettingsView: View {
    @AppStorage("launchAtLogin") private var launchAtLogin = false
    @AppStorage("showNotifications") private var showNotifications = true
    @AppStorage("confirmBeforeQuit") private var confirmBeforeQuit = false
    
    @State private var showError = false
    @State private var errorMessage = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Header
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "gear")
                        .font(.title2)
                        .foregroundColor(.themePrimary)
                    Text("General")
                        .font(.title2)
                        .fontWeight(.bold)
                }
                
                Text("Configure app behavior and preferences")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Divider()
            
            // Settings Form
            Form {
                Section {
                    Toggle("Launch at Login", isOn: $launchAtLogin)
                        .onChange(of: launchAtLogin) { newValue in
                            updateLaunchAtLogin(newValue)
                        }
                    
                    Text("Automatically start Vacuum when you log in")
                        .font(.caption)
                        .foregroundColor(.secondary)
                } header: {
                    Text("Startup")
                        .font(.headline)
                }
                
                Section {
                    Toggle("Show Notifications", isOn: $showNotifications)
                    Text("Display toast notifications for app cleaning actions")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Toggle("Confirm Before Quit", isOn: $confirmBeforeQuit)
                    Text("Ask for confirmation before quitting apps")
                        .font(.caption)
                        .foregroundColor(.secondary)
                } header: {
                    Text("Behavior")
                        .font(.headline)
                }
            }
            .formStyle(.grouped)
            
            Spacer()
        }
        .padding(24)
        .alert("Error", isPresented: $showError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
    }
    
    // MARK: - Helper Methods
    private func updateLaunchAtLogin(_ enable: Bool) {
        if #available(macOS 13.0, *) {
            do {
                if enable {
                    try SMAppService.mainApp.register()
                } else {
                    try SMAppService.mainApp.unregister()
                }
            } catch {
                // Hata durumunda kullanıcıya bildir ve ayarı geri al
                errorMessage = "Launch at login setting could not be updated: \(error.localizedDescription)"
                showError = true
                launchAtLogin = !enable
                print("Failed to update launch at login: \(error)")
            }
        } else {
            // macOS 13 öncesi için fallback
            errorMessage = "Launch at login requires macOS 13.0 or later"
            showError = true
            launchAtLogin = false
        }
    }
}

// MARK: - Safe List Settings
struct SafeListSettingsView: View {
    @StateObject private var safeListManager = SafeListManager.shared
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Header
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "shield.fill")
                        .font(.title2)
                        .foregroundColor(.themePrimary)
                    Text("Safe List")
                        .font(.title2)
                        .fontWeight(.bold)
                }
                
                Text("Protect important apps from being quit")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Divider()
            
            // User-added apps
            VStack(alignment: .leading, spacing: 12) {
                Text("Protected Apps")
                    .font(.headline)
                
                ScrollView {
                    VStack(spacing: 8) {
                        let userAddedApps = safeListManager.getUserAddedApps()
                        
                        if userAddedApps.isEmpty {
                            EmptyStateView()
                        } else {
                            ForEach(userAddedApps, id: \.self) { bundleId in
                                SafeListItemView(
                                    bundleId: bundleId,
                                    onRemove: {
                                        withAnimation {
                                            safeListManager.remove(bundleId)
                                        }
                                    }
                                )
                            }
                        }
                    }
                }
                .frame(minHeight: 200, maxHeight: 300)
            }
            
            // Info
            InfoBannerView()
            
            Spacer()
        }
        .padding(24)
    }
}

// MARK: - Safe List Subviews
private struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "shield.slash")
                .font(.system(size: 40, weight: .light))
                .foregroundColor(.secondary)
            
            Text("No custom protected apps")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Text("Right-click any app and select 'Add to Safe List'")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}

private struct SafeListItemView: View {
    let bundleId: String
    let onRemove: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "shield.checkered")
                .foregroundColor(.themePrimary)
            
            Text(bundleId)
                .font(.system(size: 12, design: .monospaced))
                .foregroundColor(.primary)
            
            Spacer()
            
            Button(action: onRemove) {
                Image(systemName: "trash")
                    .foregroundColor(.red)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Remove \(bundleId) from safe list")
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(nsColor: .controlBackgroundColor))
        )
    }
}

private struct InfoBannerView: View {
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "info.circle.fill")
                .foregroundColor(.blue)
            Text("System apps (Finder, Dock, etc.) are always protected")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.blue.opacity(0.1))
        )
    }
}

// MARK: - About Settings
struct AboutSettingsView: View {
    @State private var showCopiedAlert = false
    
    var body: some View {
        VStack(spacing: 24) {
            // Header
            VStack(spacing: 8) {
                Image(systemName: "wind")
                    .font(.system(size: 48, weight: .medium))
                    .foregroundColor(.themePrimary)
                    .padding()
                    .background(
                        Circle()
                            .fill(Color.themePrimary.opacity(0.1))
                            .frame(width: 100, height: 100)
                    )
                
                Text("Vacuum")
                    .font(.system(size: 28, weight: .bold))
                
                Text("Version \(Constants.version)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .onTapGesture {
                        copyVersionToClipboard()
                    }
                    .accessibilityHint("Tap to copy version number")
            }
            .padding(.top, 20)
            
            Text("A lightweight macOS menu bar utility\nto keep your workspace clean")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)
            
            // Links
            VStack(spacing: 12) {
                Button(action: openGitHub) {
                    HStack(spacing: 8) {
                        Image(systemName: "link.circle.fill")
                        Text("View on GitHub")
                            .fontWeight(.medium)
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(Color.themePrimary)
                    )
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Open GitHub repository")
                
                Text("Made with 🌪️ by oplta")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Copyright
            Text("© 2025 Vacuum. All rights reserved.")
                .font(.caption2)
                .foregroundColor(.secondary)
                .padding(.bottom, 8)
        }
        .padding(24)
        .alert("Copied!", isPresented: $showCopiedAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Version number copied to clipboard")
        }
    }
    
    // MARK: - Helper Methods
    private func openGitHub() {
        guard let url = URL(string: Constants.githubURL) else {
            print("Invalid GitHub URL")
            return
        }
        NSWorkspace.shared.open(url)
    }
    
    private func copyVersionToClipboard() {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(Constants.version, forType: .string)
        showCopiedAlert = true
    }
}
