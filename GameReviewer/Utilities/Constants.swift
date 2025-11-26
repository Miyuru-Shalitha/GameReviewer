//
//  Constants.swift
//  GameReviewer
//

import Foundation
import UIKit

struct Constants {
    
    // MARK: - App Info
    
    static let appName = "Game Reviewer"
    static let bundleIdentifier = "com.gamereviewer.app"
    
    // MARK: - Layout
    
    struct Layout {
        static let defaultPadding: CGFloat = 16
        static let largePadding: CGFloat = 24
        static let smallPadding: CGFloat = 8
        
        static let cornerRadius: CGFloat = 12
        static let buttonCornerRadius: CGFloat = 10
        
        static let gridColumns = 2
        static let gridSpacing: CGFloat = 16
        
        static let slideshowHeight: CGFloat = 300
    }
    
    // MARK: - Animation
    
    struct Animation {
        static let defaultDuration: TimeInterval = 0.3
        static let quickDuration: TimeInterval = 0.1
        static let autoScrollInterval: TimeInterval = 3.0
    }
    
    // MARK: - Firebase Collections
    
    struct Firebase {
        static let gamesCollection = "games"
        static let reviewsCollection = "reviews"
        static let usersCollection = "users"
    }
    
    // MARK: - User Defaults Keys
    
    struct UserDefaultsKeys {
        static let theme = "selectedTheme"
    }
    
    // MARK: - Admin
    
    struct Admin {
        static let adminEmail = "david@test.com"
    }
}
