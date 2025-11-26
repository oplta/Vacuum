import SwiftUI

enum AppTheme: String, CaseIterable, Identifiable {
    case amber = "Amber"
    case blue = "Blue"
    case purple = "Purple"
    
    var id: String { rawValue }
    
    var primaryColor: Color {
        switch self {
        case .amber:
            return Color(red: 0.91, green: 0.66, blue: 0.26)
        case .blue:
            return Color(red: 0.0, green: 0.48, blue: 1.0)
        case .purple:
            return Color(red: 0.69, green: 0.32, blue: 0.87)
        }
    }
    
    var accentColor: Color {
        switch self {
        case .amber:
            return Color(red: 0.76, green: 0.44, blue: 0.02)
        case .blue:
            return Color(red: 0.0, green: 0.3, blue: 0.7)
        case .purple:
            return Color(red: 0.5, green: 0.2, blue: 0.7)
        }
    }
    
    var icon: String {
        switch self {
        case .amber:
            return "sun.max.fill"
        case .blue:
            return "drop.fill"
        case .purple:
            return "moon.stars.fill"
        }
    }
}

class ThemeManager: ObservableObject {
    static let shared = ThemeManager()
    @Published var currentTheme: AppTheme {
        didSet {
            UserDefaults.standard.set(currentTheme.rawValue, forKey: "selectedTheme")
            NotificationCenter.default.post(name: .themeChanged, object: nil)
        }
    }
    
    private init() {
        let savedTheme = UserDefaults.standard.string(forKey: "selectedTheme") ?? AppTheme.amber.rawValue
        self.currentTheme = AppTheme(rawValue: savedTheme) ?? .amber
    }
}


extension Notification.Name {
    static let themeChanged = Notification.Name("themeChanged")
}

extension Color {
    static var themePrimary: Color {
        let theme = UserDefaults.standard.string(forKey: "selectedTheme") ?? "Amber"
        return AppTheme(rawValue: theme)?.primaryColor ?? .amberPrimary
    }
    
    static var themeAccent: Color {
        let theme = UserDefaults.standard.string(forKey: "selectedTheme") ?? "Amber"
        return AppTheme(rawValue: theme)?.accentColor ?? .amberAccent
    }
}
