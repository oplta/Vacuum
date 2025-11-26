import SwiftUI

struct PopoverView: View {
    @StateObject private var viewModel = AppListViewModel()
    @ObservedObject var themeManager = ThemeManager.shared
    
    var body: some View {
        VStack(spacing: 0) {
            // Modern Header
            VStack(spacing: 12) {
                HStack(spacing: 12) {
                    // Icon and Title
                    HStack(spacing: 8) {
                        Image(systemName: "wind")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(themeManager.currentTheme.primaryColor)
                        
                        Text("Vacuum")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.primary)
                    }
                    
                    Spacer()
                    
                    // App counter badge
                    if !viewModel.apps.isEmpty {
                        HStack(spacing: 4) {
                            Image(systemName: "app.badge")
                                .font(.system(size: 11, weight: .medium))
                            Text("\(viewModel.filteredApps.count)")
                                .font(.system(size: 12, weight: .semibold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(
                            Capsule()
                                .fill(themeManager.currentTheme.primaryColor)
                        )
                    }
                    
                    // Settings button
                    Button(action: {
                        NotificationCenter.default.post(name: .openSettings, object: nil)
                    }) {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.secondary)
                    }
                    .buttonStyle(.plain)
                    .padding(6)
                    .background(Circle().fill(Color(nsColor: .separatorColor).opacity(0.3)))
                    
                    // Quit button
                    Button(action: {
                        NSApplication.shared.terminate(nil)
                    }) {
                        Image(systemName: "power")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.red.opacity(0.8))
                    }
                    .buttonStyle(.plain)
                    .padding(6)
                    .background(Circle().fill(Color.red.opacity(0.1)))
                }
                
                // Search bar
                if !viewModel.apps.isEmpty {
                    HStack(spacing: 10) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.secondary)
                        
                        TextField("Search apps...", text: $viewModel.searchText)
                            .textFieldStyle(.plain)
                            .font(.system(size: 14))
                        
                        if !viewModel.searchText.isEmpty {
                            Button(action: {
                                viewModel.searchText = ""
                            }) {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.system(size: 16))
                                    .foregroundColor(.secondary)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color(nsColor: .separatorColor).opacity(0.2))
                    )
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 0)
                    .fill(Color(nsColor: .controlBackgroundColor))
            )
            
            Divider()
            
            // App List
            ScrollView {
                LazyVStack(spacing: 6) {
                    if viewModel.filteredApps.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: viewModel.searchText.isEmpty ? "checkmark.circle" : "magnifyingglass")
                                .font(.system(size: 40, weight: .light))
                                .foregroundColor(Color(nsColor: .separatorColor))
                            
                            Text(viewModel.searchText.isEmpty ? "No apps running" : "No matches for '\(viewModel.searchText)'")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 60)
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
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
            }
            .frame(height: 320)
            
            Divider()
            
            // Modern Footer with Actions
            VStack(spacing: 10) {
                // Select All / Deselect All
                if !viewModel.apps.isEmpty {
                    HStack(spacing: 8) {
                        let selectedCount = viewModel.filteredApps.filter { $0.isSelected }.count
                        let allSelected = selectedCount == viewModel.filteredApps.count && !viewModel.filteredApps.isEmpty
                        
                        Button(action: {
                            if allSelected {
                                viewModel.deselectAll()
                            } else {
                                viewModel.selectAll()
                            }
                        }) {
                            HStack(spacing: 6) {
                                Image(systemName: allSelected ? "checkmark.square.fill" : "square")
                                    .font(.system(size: 14, weight: .medium))
                                Text(allSelected ? "Deselect All" : "Select All")
                                    .font(.system(size: 13, weight: .medium))
                            }
                            .foregroundColor(.secondary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color(nsColor: .separatorColor).opacity(0.2))
                            )
                        }
                        .buttonStyle(.plain)
                        
                        Spacer()
                        
                        // Selected count
                        if selectedCount > 0 {
                            Text("\(selectedCount) selected")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.secondary)
                        }
                    }
                }
                
                // Clean Button
                let selectedCount = viewModel.filteredApps.filter { $0.isSelected }.count
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        viewModel.quitSelected()
                    }
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: "trash.fill")
                            .font(.system(size: 14, weight: .semibold))
                        Text(selectedCount > 0 ? "Clean \(selectedCount) App\(selectedCount == 1 ? "" : "s")" : "Clean Apps")
                            .font(.system(size: 15, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(selectedCount > 0 ? themeManager.currentTheme.primaryColor : Color.gray.opacity(0.6))
                    )
                    .shadow(color: selectedCount > 0 ? themeManager.currentTheme.primaryColor.opacity(0.3) : Color.clear, radius: 8, x: 0, y: 4)
                }
                .buttonStyle(.plain)
                .disabled(selectedCount == 0)
                .scaleEffect(selectedCount > 0 ? 1.0 : 0.98)
                .animation(.spring(response: 0.3, dampingFraction: 0.7), value: selectedCount)
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 0)
                    .fill(Color(nsColor: .controlBackgroundColor))
            )
        }
        .onReceive(NotificationCenter.default.publisher(for: .cleanSelectedApps)) { _ in
            viewModel.quitSelected()
        }
        .frame(width: 340)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(nsColor: .windowBackgroundColor))
        )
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
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)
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
