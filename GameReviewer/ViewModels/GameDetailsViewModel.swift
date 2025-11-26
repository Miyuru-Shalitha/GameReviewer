//
//  GameDetailsViewModel.swift
//  GameReviewer
//

import Foundation
import SwiftUI

@Observable
class GameDetailsViewModel {
    var game: Game
    var reviews: [Review] = []
    var isLoading = true
    var errorMessage: String?
    var showAddReview = false
    
    init(game: Game) {
        self.game = game
        fetchReviews()
    }
    
    func fetchReviews() {
        isLoading = true
        errorMessage = nil
        
        FirebaseService.shared.fetchReviews(for: game.id) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success(let reviews):
                    self?.reviews = reviews
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    // Try to load from cache if Firebase fails
                    if let gameId = self?.game.id {
                        let cachedReviews = CoreDataManager.shared.fetchReviews(for: gameId)
                        if !cachedReviews.isEmpty {
                            self?.reviews = cachedReviews
                        }
                    }
                }
            }
        }
    }
    
    func addReview(rating: Double, comment: String, completion: @escaping (Bool) -> Void) {
        guard let user = AuthService.shared.currentUser else {
            errorMessage = "You must be logged in to add a review"
            completion(false)
            return
        }
        
        guard !comment.isEmpty else {
            errorMessage = "Please enter a comment"
            completion(false)
            return
        }
        
        FirebaseService.shared.addReview(
            gameId: game.id,
            gameName: game.title,
            userId: user.uid,
            username: user.username,
            rating: rating,
            comment: comment
        ) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    self?.showAddReview = false
                    self?.fetchReviews()
                    completion(true)
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    completion(false)
                }
            }
        }
    }
}
