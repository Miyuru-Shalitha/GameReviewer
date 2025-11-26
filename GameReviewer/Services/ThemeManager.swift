//
//  ThemeManager.swift
//  GameReviewer
//

import UIKit

class ThemeManager {
    static let shared = ThemeManager()
    
    private let userDefaults = UserDefaults.standard
    private let themeKey = "selectedTheme"
    
    enum Theme: String {
        case light = "light"
        case dark = "dark"
        case system = "system"
    }
    
    var currentTheme: Theme {
        get {
            if let themeString = userDefaults.string(forKey: themeKey),
               let theme = Theme(rawValue: themeString) {
                return theme
            }
            return .system
        }
        set {
            userDefaults.set(newValue.rawValue, forKey: themeKey)
            applyTheme(newValue)
        }
    }
    
    var isDarkMode: Bool {
        switch currentTheme {
        case .light:
            return false
        case .dark:
            return true
        case .system:
            return UITraitCollection.current.userInterfaceStyle == .dark
        }
    }
    
    private init() {
        applyTheme(currentTheme)
    }
    
    func applyTheme(_ theme: Theme) {
        let style: UIUserInterfaceStyle
        
        switch theme {
        case .light:
            style = .light
        case .dark:
            style = .dark
        case .system:
            style = .unspecified
        }
        
        // Apply to all windows
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            windowScene.windows.forEach { window in
                window.overrideUserInterfaceStyle = style
            }
        }
    }
    
    func toggleTheme() {
        currentTheme = isDarkMode ? .light : .dark
    }
    
    // MARK: - Colors
    
    struct Colors {
        static var background: UIColor {
            return UIColor { traitCollection in
                traitCollection.userInterfaceStyle == .dark ? .black : .white
            }
        }
        
        static var cardBackground: UIColor {
            return UIColor { traitCollection in
                traitCollection.userInterfaceStyle == .dark ? UIColor(white: 0.17, alpha: 1.0) : UIColor(white: 0.98, alpha: 1.0)
            }
        }
        
        static var text: UIColor {
            return UIColor { traitCollection in
                traitCollection.userInterfaceStyle == .dark ? .white : .black
            }
        }
        
        static var textSecondary: UIColor {
            return UIColor { traitCollection in
                traitCollection.userInterfaceStyle == .dark ? UIColor(white: 0.6, alpha: 1.0) : UIColor(white: 0.56, alpha: 1.0)
            }
        }
        
        static var border: UIColor {
            return UIColor { traitCollection in
                traitCollection.userInterfaceStyle == .dark ? UIColor(white: 0.22, alpha: 1.0) : UIColor(white: 0.9, alpha: 1.0)
            }
        }
        
        static var inputBackground: UIColor {
            return UIColor { traitCollection in
                traitCollection.userInterfaceStyle == .dark ? UIColor(white: 0.11, alpha: 1.0) : UIColor(white: 0.95, alpha: 1.0)
            }
        }
        
        static let primary = UIColor(red: 0/255, green: 122/255, blue: 255/255, alpha: 1.0) // iOS blue
        static let star = UIColor(red: 255/255, green: 215/255, blue: 0/255, alpha: 1.0) // Gold
        static let destructive = UIColor(red: 255/255, green: 59/255, blue: 48/255, alpha: 1.0) // iOS red
    }
}
