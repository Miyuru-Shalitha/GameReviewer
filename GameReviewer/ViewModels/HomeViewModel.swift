//
//  HomeViewModel.swift
//  GameReviewer
//

import Foundation
import SwiftUI

@Observable
class HomeViewModel {
    var games: [Game] = []
    var filteredGames: [Game] = []
    var isLoading = true
    var errorMessage: String?
    var searchText = "" {
        didSet {
            filterGames()
        }
    }
    
    init() {
        fetchGames()
    }
    
    func fetchGames() {
        isLoading = true
        errorMessage = nil
        
        FirebaseService.shared.fetchGames { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success(let games):
                    self?.games = games
                    self?.filterGames()
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                    // Try to load from cache if Firebase fails
                    let cachedGames = CoreDataManager.shared.fetchGames()
                    if !cachedGames.isEmpty {
                        self?.games = cachedGames
                        self?.filterGames()
                    }
                }
            }
        }
    }
    
    func refreshGames() {
        fetchGames()
    }
    
    private func filterGames() {
        if searchText.isEmpty {
            filteredGames = games
        } else {
            filteredGames = games.filter { 
                $0.title.lowercased().contains(searchText.lowercased()) ||
                $0.genre.lowercased().contains(searchText.lowercased())
            }
        }
    }
}
