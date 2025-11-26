import SwiftUI

extension Color {
    // MARK: - Amber Minimal Theme Colors
    
    // Primary amber color
    static let amberPrimary = Color(red: 0.91, green: 0.66, blue: 0.26) // #E8A943
    static let amberPrimaryDark = Color(red: 0.85, green: 0.47, blue: 0.02) // #D97706
    
    // Background colors
    static let amberBackground = Color(nsColor: .windowBackgroundColor)
    static let amberCard = Color(nsColor: .controlBackgroundColor)
    
    // Foreground colors
    static let amberForeground = Color(nsColor: .labelColor)
    static let amberSecondary = Color(nsColor: .secondaryLabelColor)
    
    // Accent colors
    static let amberAccent = Color(red: 0.76, green: 0.44, blue: 0.02) // Darker amber
    static let amberAccentForeground = Color(red: 0.95, green: 0.90, blue: 0.78)
    
    // Muted colors
    static let amberMuted = Color(nsColor: .separatorColor)
    static let amberMutedForeground = Color(nsColor: .tertiaryLabelColor)
    
    // Border colors
    static let amberBorder = Color(nsColor: .separatorColor).opacity(0.3)
    
    // Destructive/Error
    static let amberDestructive = Color(red: 0.85, green: 0.35, blue: 0.22) // Red-orange
    
    // Success
    static let amberSuccess = Color(red: 0.4, green: 0.7, blue: 0.3) // Green
    
    // Warning
    static let amberWarning = Color(red: 0.95, green: 0.6, blue: 0.07) // Orange
    
    // Info
    static let amberInfo = Color(red: 0.3, green: 0.6, blue: 0.85) // Blue
}
