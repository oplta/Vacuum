import SwiftUI

struct ToastView: View {
    let message: String
    let type: ToastManager.ToastType
    let onDismiss: () -> Void
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: iconName)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(iconColor)
            
            Text(message)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.primary)
            
            Spacer()
            
            Button(action: onDismiss) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundColor(.secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(backgroundColor)
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(borderColor, lineWidth: 1)
        )
    }
    
    private var iconName: String {
        switch type {
        case .success:
            return "checkmark.circle.fill"
        case .error:
            return "exclamationmark.triangle.fill"
        case .info:
            return "info.circle.fill"
        case .warning:
            return "exclamationmark.circle.fill"
        }
    }
    
    private var iconColor: Color {
        switch type {
        case .success:
            return .amberSuccess
        case .error:
            return .amberDestructive
        case .info:
            return .amberInfo
        case .warning:
            return .amberWarning
        }
    }
    
    private var backgroundColor: Color {
        Color(nsColor: .controlBackgroundColor)
    }
    
    private var borderColor: Color {
        switch type {
        case .success:
            return .amberSuccess.opacity(0.3)
        case .error:
            return .amberDestructive.opacity(0.3)
        case .info:
            return .amberPrimary.opacity(0.3)
        case .warning:
            return .amberWarning.opacity(0.3)
        }
    }
}
