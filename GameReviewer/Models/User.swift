//
//  User.swift
//  GameReviewer
//

import Foundation

struct User: Codable {
    let uid: String
    let email: String
    let username: String
    let isAdmin: Bool
    let createdAt: String
    
    enum CodingKeys: String, CodingKey {
        case uid
        case email
        case username
        case isAdmin
        case createdAt
    }
    
    init(uid: String, email: String, username: String, isAdmin: Bool = false, createdAt: String) {
        self.uid = uid
        self.email = email
        self.username = username
        self.isAdmin = isAdmin
        self.createdAt = createdAt
    }
    
    var formattedCreatedDate: String {
        let isoFormatter = ISO8601DateFormatter()
        if let date = isoFormatter.date(from: createdAt) {
            let formatter = DateFormatter()
            formatter.dateFormat = "MMMM d, yyyy"
            return formatter.string(from: date)
        }
        return createdAt
    }
}
