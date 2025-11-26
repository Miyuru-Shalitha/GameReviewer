//
//  CoreDataManager.swift
//  GameReviewer
//

import Foundation
import CoreData

class CoreDataManager {
    static let shared = CoreDataManager()
    
    private init() {}
    
    // MARK: - Core Data Stack
    
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "GameReviewer")
        container.loadPersistentStores { description, error in
            if let error = error {
                fatalError("Unable to load persistent stores: \(error)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        return container
    }()
    
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    // MARK: - Core Data Saving
    
    func saveContext() {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Error saving context: \(error)")
            }
        }
    }
    
    // MARK: - Game Operations
    
    func saveGame(_ game: Game) {
        let context = persistentContainer.viewContext
        
        // Check if game already exists
        let fetchRequest: NSFetchRequest<GameEntity> = GameEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", game.id)
        
        do {
            let results = try context.fetch(fetchRequest)
            let gameEntity = results.first ?? GameEntity(context: context)
            
            gameEntity.id = game.id
            gameEntity.title = game.title
            gameEntity.gameDescription = game.description
            gameEntity.genre = game.genre
            gameEntity.rating = game.rating
            gameEntity.thumbnail = game.thumbnail
            gameEntity.slideshow = game.slideshow as NSArray
            gameEntity.platforms = (game.platforms ?? []) as NSArray
            gameEntity.style = (game.style ?? []) as NSArray
            gameEntity.createdAt = game.createdAt
            gameEntity.lastSynced = Date()
            
            saveContext()
        } catch {
            print("Error saving game: \(error)")
        }
    }
    
    func saveGames(_ games: [Game]) {
        games.forEach { saveGame($0) }
    }
    
    func fetchGames() -> [Game] {
        let fetchRequest: NSFetchRequest<GameEntity> = GameEntity.fetchRequest()
        fetchRequest.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: false)]
        
        do {
            let gameEntities = try context.fetch(fetchRequest)
            return gameEntities.compactMap { entity -> Game? in
                guard let id = entity.id,
                      let title = entity.title,
                      let description = entity.gameDescription,
                      let genre = entity.genre,
                      let thumbnail = entity.thumbnail,
                      let slideshow = entity.slideshow as? [String],
                      let createdAt = entity.createdAt else {
                    return nil
                }
                
                return Game(
                    id: id,
                    title: title,
                    description: description,
                    genre: genre,
                    rating: entity.rating,
                    thumbnail: thumbnail,
                    slideshow: slideshow,
                    platforms: entity.platforms as? [String],
                    style: entity.style as? [String],
                    createdAt: createdAt
                )
            }
        } catch {
            print("Error fetching games: \(error)")
            return []
        }
    }
    
    func deleteGame(id: String) {
        let fetchRequest: NSFetchRequest<GameEntity> = GameEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", id)
        
        do {
            let results = try context.fetch(fetchRequest)
            results.forEach { context.delete($0) }
            saveContext()
        } catch {
            print("Error deleting game: \(error)")
        }
    }
    
    // MARK: - Review Operations
    
    func saveReview(_ review: Review) {
        let context = persistentContainer.viewContext
        
        // Check if review already exists
        let fetchRequest: NSFetchRequest<ReviewEntity> = ReviewEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", review.id)
        
        do {
            let results = try context.fetch(fetchRequest)
            let reviewEntity = results.first ?? ReviewEntity(context: context)
            
            reviewEntity.id = review.id
            reviewEntity.gameId = review.gameId
            reviewEntity.gameName = review.gameName
            reviewEntity.userId = review.userId
            reviewEntity.username = review.username
            reviewEntity.rating = review.rating
            reviewEntity.comment = review.comment
            reviewEntity.date = review.date
            reviewEntity.lastSynced = Date()
            
            saveContext()
        } catch {
            print("Error saving review: \(error)")
        }
    }
    
    func saveReviews(_ reviews: [Review]) {
        reviews.forEach { saveReview($0) }
    }
    
    func fetchReviews(for gameId: String) -> [Review] {
        let fetchRequest: NSFetchRequest<ReviewEntity> = ReviewEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "gameId == %@", gameId)
        fetchRequest.sortDescriptors = [NSSortDescriptor(key: "date", ascending: false)]
        
        do {
            let reviewEntities = try context.fetch(fetchRequest)
            return reviewEntities.compactMap { entity -> Review? in
                guard let id = entity.id,
                      let gameId = entity.gameId,
                      let gameName = entity.gameName,
                      let userId = entity.userId,
                      let username = entity.username,
                      let comment = entity.comment,
                      let date = entity.date else {
                    return nil
                }
                
                return Review(
                    id: id,
                    gameId: gameId,
                    gameName: gameName,
                    userId: userId,
                    username: username,
                    rating: entity.rating,
                    comment: comment,
                    date: date
                )
            }
        } catch {
            print("Error fetching reviews: \(error)")
            return []
        }
    }
    
    func deleteReview(id: String) {
        let fetchRequest: NSFetchRequest<ReviewEntity> = ReviewEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %@", id)
        
        do {
            let results = try context.fetch(fetchRequest)
            results.forEach { context.delete($0) }
            saveContext()
        } catch {
            print("Error deleting review: \(error)")
        }
    }
    
    // MARK: - User Operations
    
    func saveUser(_ user: User) {
        let context = persistentContainer.viewContext
        
        // Check if user already exists
        let fetchRequest: NSFetchRequest<CachedUserEntity> = CachedUserEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "uid == %@", user.uid)
        
        do {
            let results = try context.fetch(fetchRequest)
            let userEntity = results.first ?? CachedUserEntity(context: context)
            
            userEntity.uid = user.uid
            userEntity.email = user.email
            userEntity.username = user.username
            userEntity.isAdmin = user.isAdmin
            userEntity.createdAt = user.createdAt
            
            saveContext()
        } catch {
            print("Error saving user: \(error)")
        }
    }
    
    func fetchUser(uid: String) -> User? {
        let fetchRequest: NSFetchRequest<CachedUserEntity> = CachedUserEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "uid == %@", uid)
        
        do {
            let results = try context.fetch(fetchRequest)
            guard let entity = results.first,
                  let uid = entity.uid,
                  let email = entity.email,
                  let username = entity.username,
                  let createdAt = entity.createdAt else {
                return nil
            }
            
            return User(
                uid: uid,
                email: email,
                username: username,
                isAdmin: entity.isAdmin,
                createdAt: createdAt
            )
        } catch {
            print("Error fetching user: \(error)")
            return nil
        }
    }
    
    func deleteUser(uid: String) {
        let fetchRequest: NSFetchRequest<CachedUserEntity> = CachedUserEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "uid == %@", uid)
        
        do {
            let results = try context.fetch(fetchRequest)
            results.forEach { context.delete($0) }
            saveContext()
        } catch {
            print("Error deleting user: \(error)")
        }
    }
    
    // MARK: - Clear All Data
    
    func clearAllData() {
        let entities = persistentContainer.managedObjectModel.entities
        entities.forEach { entity in
            if let entityName = entity.name {
                let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: entityName)
                let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
                
                do {
                    try context.execute(deleteRequest)
                    saveContext()
                } catch {
                    print("Error clearing \(entityName): \(error)")
                }
            }
        }
    }
}
