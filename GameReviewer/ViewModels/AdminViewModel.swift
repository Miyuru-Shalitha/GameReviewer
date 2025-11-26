//
//  AdminViewModel.swift
//  GameReviewer
//

import Foundation
import SwiftUI

@Observable
class AdminViewModel {
    var title = ""
    var description = ""
    var genre = ""
    var rating = 5.0
    var thumbnail = ""
    var slideshow: [String] = ["", "", ""]
    var platforms: [String] = []
    var style: [String] = []
    
    var isLoading = false
    var errorMessage: String?
    var successMessage: String?
    
    let availablePlatforms = ["PC", "PlayStation", "Xbox", "Nintendo Switch", "Mobile", "VR"]
    let availableStyles = ["Action", "Adventure", "RPG", "Strategy", "Simulation", "Sports", "Racing", "Puzzle"]
    
    func addGame(completion: @escaping (Bool) -> Void) {
        guard validateForm() else {
            completion(false)
            return
        }
        
        isLoading = true
        errorMessage = nil
        successMessage = nil
        
        let validSlideshow = slideshow.filter { !$0.isEmpty }
        
        FirebaseService.shared.addGame(
            title: title,
            description: description,
            genre: genre,
            rating: rating,
            thumbnail: thumbnail,
            slideshow: validSlideshow,
            platforms: platforms,
            style: style
        ) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success:
                    self?.successMessage = "Game added successfully!"
                    self?.resetForm()
                    completion(true)
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    completion(false)
                }
            }
        }
    }
    
    private func validateForm() -> Bool {
        if title.isEmpty {
            errorMessage = "Please enter a title"
            return false
        }
        
        if description.isEmpty {
            errorMessage = "Please enter a description"
            return false
        }
        
        if genre.isEmpty {
            errorMessage = "Please enter a genre"
            return false
        }
        
        if thumbnail.isEmpty {
            errorMessage = "Please enter a thumbnail URL"
            return false
        }
        
        if slideshow.allSatisfy({ $0.isEmpty }) {
            errorMessage = "Please enter at least one slideshow image URL"
            return false
        }
        
        if platforms.isEmpty {
            errorMessage = "Please select at least one platform"
            return false
        }
        
        if style.isEmpty {
            errorMessage = "Please select at least one style"
            return false
        }
        
        return true
    }
    
    func togglePlatform(_ platform: String) {
        if platforms.contains(platform) {
            platforms.removeAll { $0 == platform }
        } else {
            platforms.append(platform)
        }
    }
    
    func toggleStyle(_ styleItem: String) {
        if style.contains(styleItem) {
            style.removeAll { $0 == styleItem }
        } else {
            style.append(styleItem)
        }
    }
    
    private func resetForm() {
        title = ""
        description = ""
        genre = ""
        rating = 5.0
        thumbnail = ""
        slideshow = ["", "", ""]
        platforms = []
        style = []
    }
}
