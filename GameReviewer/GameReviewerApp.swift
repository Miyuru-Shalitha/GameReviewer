//
//  GameReviewerApp.swift
//  GameReviewer
//

import SwiftUI
import FirebaseCore

@main
struct GameReviewerApp: App {
    @State private var themeManager = ThemeManager.shared
    
    init() {
        // Configure Firebase
        FirebaseApp.configure()
        
        // Initialize Core Data
        _ = CoreDataManager.shared
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(themeManager)
                .preferredColorScheme(themeManager.currentTheme.colorScheme)
        }
    }
}
