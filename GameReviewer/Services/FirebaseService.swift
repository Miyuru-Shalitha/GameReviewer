//
//  FirebaseService.swift
//  GameReviewer
//

import Foundation
import FirebaseFirestore

class FirebaseService {
    static let shared = FirebaseService()
    private let db = Firestore.firestore()
    
    private init() {}
    
    // MARK: - Games
    
    func fetchGames(completion: @escaping (Result<[Game], Error>) -> Void) {
        // First, return cached data immediately
        let cachedGames = CoreDataManager.shared.fetchGames()
        if !cachedGames.isEmpty {
            completion(.success(cachedGames))
        }
        
        // Then fetch from Firebase and update cache
        db.collection("games")
            .order(by: "createdAt", descending: true)
            .addSnapshotListener { querySnapshot, error in
                if let error = error {
                    // If we have cached data, don't fail - just use cache
                    if cachedGames.isEmpty {
                        completion(.failure(error))
                    }
                    return
                }
                
                guard let documents = querySnapshot?.documents else {
                    if cachedGames.isEmpty {
                        completion(.success([]))
                    }
                    return
                }
                
                let games = documents.compactMap { document -> Game? in
                    var data = document.data()
                    data["id"] = document.documentID
                    
                    do {
                        let jsonData = try JSONSerialization.data(withJSONObject: data)
                        let game = try JSONDecoder().decode(Game.self, from: jsonData)
                        return game
                    } catch {
                        print("Error decoding game: \(error)")
                        return nil
                    }
                }
                
                // Save to Core Data
                CoreDataManager.shared.saveGames(games)
                
                // Return fresh data
                completion(.success(games))
            }
    }
    
    // MARK: - Reviews
    
    func fetchReviews(for gameId: String, completion: @escaping (Result<[Review], Error>) -> Void) {
        // First, return cached data immediately
        let cachedReviews = CoreDataManager.shared.fetchReviews(for: gameId)
        if !cachedReviews.isEmpty {
            completion(.success(cachedReviews))
        }
        
        // Then fetch from Firebase and update cache
        db.collection("reviews")
            .whereField("gameId", isEqualTo: gameId)
            .addSnapshotListener { querySnapshot, error in
                if let error = error {
                    // If we have cached data, don't fail - just use cache
                    if cachedReviews.isEmpty {
                        completion(.failure(error))
                    }
                    return
                }
                
                guard let documents = querySnapshot?.documents else {
                    if cachedReviews.isEmpty {
                        completion(.success([]))
                    }
                    return
                }
                
                let reviews = documents.compactMap { document -> Review? in
                    var data = document.data()
                    data["id"] = document.documentID
                    
                    do {
                        let jsonData = try JSONSerialization.data(withJSONObject: data)
                        let review = try JSONDecoder().decode(Review.self, from: jsonData)
                        return review
                    } catch {
                        print("Error decoding review: \(error)")
                        return nil
                    }
                }
                
                // Sort by date descending
                let sortedReviews = reviews.sorted { review1, review2 in
                    let formatter = ISO8601DateFormatter()
                    let date1 = formatter.date(from: review1.date) ?? Date.distantPast
                    let date2 = formatter.date(from: review2.date) ?? Date.distantPast
                    return date1 > date2
                }
                
                // Save to Core Data
                CoreDataManager.shared.saveReviews(sortedReviews)
                
                // Return fresh data
                completion(.success(sortedReviews))
            }
    }
    
    func addReview(gameId: String, gameName: String, userId: String, username: String, rating: Double, comment: String, completion: @escaping (Result<Void, Error>) -> Void) {
        let reviewData: [String: Any] = [
            "gameId": gameId,
            "gameName": gameName,
            "userId": userId,
            "username": username,
            "rating": rating,
            "comment": comment,
            "date": ISO8601DateFormatter().string(from: Date())
        ]
        
        db.collection("reviews").addDocument(data: reviewData) { error in
            if let error = error {
                completion(.failure(error))
            } else {
                completion(.success(()))
            }
        }
    }
    
    // MARK: - Admin
    
    func addGame(title: String, description: String, genre: String, rating: Double, thumbnail: String, slideshow: [String], platforms: [String], style: [String], completion: @escaping (Result<Void, Error>) -> Void) {
        let gameData: [String: Any] = [
            "title": title,
            "description": description,
            "genre": genre,
            "rating": rating,
            "thumbnail": thumbnail,
            "slideshow": slideshow,
            "platforms": platforms,
            "style": style,
            "createdAt": ISO8601DateFormatter().string(from: Date())
        ]
        
        db.collection("games").addDocument(data: gameData) { error in
            if let error = error {
                completion(.failure(error))
            } else {
                completion(.success(()))
            }
        }
    }
}
