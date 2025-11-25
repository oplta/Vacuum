import SwiftUI

struct PopoverView: View {
    @StateObject private var viewModel = AppListViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Image(systemName: "wind") // Placeholder icon
                    .font(.system(size: 18, weight: .bold))
                Text("Vacuum")
                    .font(.system(size: 16, weight: .bold))
                
                // App counter badge
                if !viewModel.apps.isEmpty {
                    Text("\(viewModel.filteredApps.count)")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Capsule().fill(Color.blue))
                }
                
                Spacer()
                
                Button(action: {
                    NotificationCenter.default.post(name: .openSettings, object: nil)
                }) {
                    Image(systemName: "gearshape")
                        .foregroundColor(.secondary)
                }
                .buttonStyle(.plain)
                
                Button(action: {
                    NSApplication.shared.terminate(nil)
                }) {
                    Image(systemName: "power")
                        .foregroundColor(.secondary)
                }
                .buttonStyle(.plain)
                .padding(.leading, 8)
            }
            .padding()
            .background(GlassView(material: .headerView))
            
            // Search bar
            if !viewModel.apps.isEmpty {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.secondary)
                    
                    TextField("Search apps...", text: $viewModel.searchText)
                        .textFieldStyle(.plain)
                    
                    if !viewModel.searchText.isEmpty {
                        Button(action: {
                            viewModel.searchText = ""
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.secondary)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color(nsColor: .controlBackgroundColor))
            }
            
            Divider()
            
            // List
            ScrollView {
                LazyVStack(spacing: 4) {
                    if viewModel.filteredApps.isEmpty {
                        if viewModel.searchText.isEmpty {
                            Text("No apps to clean")
                                .foregroundColor(.secondary)
                                .padding(.top, 40)
                        } else {
                            Text("No apps match '\(viewModel.searchText)'")
                                .foregroundColor(.secondary)
                                .padding(.top, 40)
                        }
                    } else {
                        ForEach(viewModel.filteredApps) { app in
                            AppRowView(
                                app: app,
                                onToggle: {
                                    viewModel.toggleSelection(for: app)
                                },
                                onForceQuit: {
                                    viewModel.forceQuit(app)
                                },
                                onAddToSafeList: {
                                    viewModel.safeListManager.add(app.bundleIdentifier)
                                    viewModel.toastManager.show("\(app.name) added to safe list", type: .success)
                                    viewModel.fetchApps()
                                }
                            )
                        }
                    }
                }
                .padding(10)
            }
            .frame(height: 300)
            
            Divider()
            
            // Footer
            HStack {
                Spacer()
                
                let selectedCount = viewModel.filteredApps.filter { $0.isSelected }.count
                Button(action: {
                    withAnimation {
                        viewModel.quitSelected()
                    }
                }) {
                    Text("Clean (\(selectedCount))")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)
                        .background(
                            Capsule()
                                .fill(selectedCount > 0 ? Color.blue : Color.gray)
                        )
                }
                .buttonStyle(.plain)
                .disabled(selectedCount == 0)
            }
            .padding()
            .background(GlassView(material: .headerView))
        }
        .frame(width: 320)
        .background(GlassView(material: .hudWindow))
        .overlay(
            // Toast overlay
            VStack {
                Spacer()
                if viewModel.toastManager.isShowing {
                    ToastView(
                        message: viewModel.toastManager.message,
                        type: viewModel.toastManager.type,
                        onDismiss: {
                            viewModel.toastManager.dismiss()
                        }
                    )
                    .padding()
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .animation(.spring(response: 0.3, dampingFraction: 0.8), value: viewModel.toastManager.isShowing)
        )
    }
}

// Notification name for opening settings
extension Notification.Name {
    static let openSettings = Notification.Name("openSettings")
}

