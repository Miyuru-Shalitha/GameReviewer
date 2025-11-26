//
//  Game.swift
//  GameReviewer
//

import Foundation

struct Game: Codable, Identifiable {
    let id: String
    let title: String
    let description: String
    let genre: String
    let rating: Double
    let thumbnail: String
    let slideshow: [String]
    let platforms: [String]?
    let style: [String]?
    let createdAt: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description
        case genre
        case rating
        case thumbnail
        case slideshow
        case platforms
        case style
        case createdAt
    }
    
    init(id: String, title: String, description: String, genre: String, rating: Double, thumbnail: String, slideshow: [String], platforms: [String]? = nil, style: [String]? = nil, createdAt: String) {
        self.id = id
        self.title = title
        self.description = description
        self.genre = genre
        self.rating = rating
        self.thumbnail = thumbnail
        self.slideshow = slideshow
        self.platforms = platforms
        self.style = style
        self.createdAt = createdAt
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(String.self, forKey: .id)
        title = try container.decode(String.self, forKey: .title)
        description = try container.decode(String.self, forKey: .description)
        genre = try container.decode(String.self, forKey: .genre)
        rating = try container.decode(Double.self, forKey: .rating)
        thumbnail = try container.decode(String.self, forKey: .thumbnail)
        slideshow = try container.decode([String].self, forKey: .slideshow)
        platforms = try container.decodeIfPresent([String].self, forKey: .platforms)
        style = try container.decodeIfPresent([String].self, forKey: .style)
        createdAt = try container.decode(String.self, forKey: .createdAt)
    }
}
