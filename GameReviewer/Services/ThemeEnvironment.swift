//
//  ThemeEnvironment.swift
//  GameReviewer
//

import SwiftUI

// MARK: - Theme Manager for SwiftUI

@Observable
class ThemeManager {
    static let shared = ThemeManager()
    
    var currentTheme: Theme = .system {
        didSet {
            UserDefaults.standard.set(currentTheme.rawValue, forKey: "selectedTheme")
        }
    }
    
    enum Theme: String, CaseIterable {
        case light = "light"
        case dark = "dark"
        case system = "system"
        
        var colorScheme: ColorScheme? {
            switch self {
            case .light:
                return .light
            case .dark:
                return .dark
            case .system:
                return nil
            }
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
        if let themeString = UserDefaults.standard.string(forKey: "selectedTheme"),
           let theme = Theme(rawValue: themeString) {
            currentTheme = theme
        }
    }
    
    func toggleTheme() {
        currentTheme = isDarkMode ? .light : .dark
    }
}

// MARK: - Theme Colors

extension Color {
    static let theme = ThemeColors()
}

struct ThemeColors {
    let background = Color("BackgroundColor", bundle: nil)
    let cardBackground = Color("CardBackgroundColor", bundle: nil)
    let text = Color("TextColor", bundle: nil)
    let textSecondary = Color("TextSecondaryColor", bundle: nil)
    let border = Color("BorderColor", bundle: nil)
    let inputBackground = Color("InputBackgroundColor", bundle: nil)
    let primary = Color(red: 0/255, green: 122/255, blue: 255/255)
    let star = Color(red: 255/255, green: 215/255, blue: 0/255)
    let destructive = Color(red: 255/255, green: 59/255, blue: 48/255)
}

// MARK: - Fallback Colors (if asset colors not found)

extension Color {
    static var adaptiveBackground: Color {
        Color(uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? .black : .white
        })
    }
    
    static var adaptiveCardBackground: Color {
        Color(uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? 
                UIColor(white: 0.17, alpha: 1.0) : 
                UIColor(white: 0.98, alpha: 1.0)
        })
    }
    
    static var adaptiveText: Color {
        Color(uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? .white : .black
        })
    }
    
    static var adaptiveTextSecondary: Color {
        Color(uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? 
                UIColor(white: 0.6, alpha: 1.0) : 
                UIColor(white: 0.56, alpha: 1.0)
        })
    }
    
    static var adaptiveBorder: Color {
        Color(uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? 
                UIColor(white: 0.22, alpha: 1.0) : 
                UIColor(white: 0.9, alpha: 1.0)
        })
    }
    
    static var adaptiveInputBackground: Color {
        Color(uiColor: UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? 
                UIColor(white: 0.11, alpha: 1.0) : 
                UIColor(white: 0.95, alpha: 1.0)
        })
    }
}
