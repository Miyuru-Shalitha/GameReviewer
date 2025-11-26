//
//  Review.swift
//  GameReviewer
//

import Foundation

struct Review: Codable, Identifiable {
    let id: String
    let gameId: String
    let gameName: String
    let userId: String
    let username: String
    let rating: Double
    let comment: String
    let date: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case gameId
        case gameName
        case userId
        case username
        case rating
        case comment
        case date
    }
    
    init(id: String, gameId: String, gameName: String, userId: String, username: String, rating: Double, comment: String, date: String) {
        self.id = id
        self.gameId = gameId
        self.gameName = gameName
        self.userId = userId
        self.username = username
        self.rating = rating
        self.comment = comment
        self.date = date
    }
    
    var formattedDate: String {
        let isoFormatter = ISO8601DateFormatter()
        if let date = isoFormatter.date(from: date) {
            let formatter = DateFormatter()
            formatter.dateStyle = .medium
            return formatter.string(from: date)
        }
        return date
    }
}
