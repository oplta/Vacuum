import Foundation

class ToastManager: ObservableObject {
    @Published var isShowing: Bool = false
    @Published var message: String = ""
    @Published var type: ToastType = .info
    
    private var dismissTask: Task<Void, Never>?
    
    enum ToastType {
        case success
        case error
        case info
        case warning
    }
    
    func show(_ message: String, type: ToastType = .info, duration: TimeInterval = 3.0) {
        // Cancel any existing dismiss task
        dismissTask?.cancel()
        
        self.message = message
        self.type = type
        self.isShowing = true
        
        // Auto-dismiss after duration
        dismissTask = Task { @MainActor in
            try? await Task.sleep(nanoseconds: UInt64(duration * 1_000_000_000))
            if !Task.isCancelled {
                self.isShowing = false
            }
        }
    }
    
    func dismiss() {
        dismissTask?.cancel()
        isShowing = false
    }
}
