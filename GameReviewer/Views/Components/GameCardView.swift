//
//  GameCardView.swift
//  GameReviewer
//

import SwiftUI

struct GameCardView: View {
    let game: Game
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Thumbnail Image
            AsyncImage(url: URL(string: game.thumbnail)) { phase in
                switch phase {
                case .empty:
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .aspectRatio(0.7, contentMode: .fit)
                        .shimmerEffect()
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 200)
                        .clipped()
                case .failure:
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .aspectRatio(0.7, contentMode: .fit)
                        .overlay(
                            Image(systemName: "photo")
                                .foregroundColor(.gray)
                        )
                @unknown default:
                    EmptyView()
                }
            }
            .frame(height: 200)
            .cornerRadius(12, corners: [.topLeft, .topRight])
            
            // Info Container
            VStack(alignment: .leading, spacing: 4) {
                Text(game.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(Color.adaptiveText)
                    .lineLimit(1)
                
                RatingStarsView(rating: game.rating, size: 14)
            }
            .padding(8)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.adaptiveCardBackground)
            .cornerRadius(12, corners: [.bottomLeft, .bottomRight])
        }
        .cardStyle()
    }
}

// Helper extension for corner radius on specific corners
extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    GameCardView(game: Game(
        id: "1",
        title: "Sample Game",
        description: "A great game",
        genre: "Action",
        rating: 4.5,
        thumbnail: "https://via.placeholder.com/300x400",
        slideshow: [],
        platforms: ["PC"],
        style: ["Action"],
        createdAt: "2024-01-01"
    ))
    .frame(width: 180, height: 270)
    .padding()
}
