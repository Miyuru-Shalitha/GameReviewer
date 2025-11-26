//
//  GameDetailsView.swift
//  GameReviewer
//

import SwiftUI

struct GameDetailsView: View {
    let game: Game
    @State private var viewModel: GameDetailsViewModel
    @State private var selectedImageIndex = 0
    
    init(game: Game) {
        self.game = game
        _viewModel = State(initialValue: GameDetailsViewModel(game: game))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Image Slideshow
                TabView(selection: $selectedImageIndex) {
                    ForEach(0..<game.slideshow.count, id: \.self) { index in
                        AsyncImage(url: URL(string: game.slideshow[index])) { phase in
                            switch phase {
                            case .empty:
                                Rectangle()
                                    .fill(Color.gray.opacity(0.3))
                                    .aspectRatio(16/9, contentMode: .fit)
                                    .shimmerEffect()
                            case .success(let image):
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(height: 250)
                                    .clipped()
                            case .failure:
                                Rectangle()
                                    .fill(Color.gray.opacity(0.3))
                                    .aspectRatio(16/9, contentMode: .fit)
                                    .overlay(
                                        Image(systemName: "photo")
                                            .foregroundColor(.gray)
                                    )
                            @unknown default:
                                EmptyView()
                            }
                        }
                        .tag(index)
                    }
                }
                .frame(height: 250)
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
                
                VStack(alignment: .leading, spacing: 16) {
                    // Title and Rating
                    VStack(alignment: .leading, spacing: 8) {
                        Text(game.title)
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(Color.adaptiveText)
                        
                        HStack(spacing: 12) {
                            RatingStarsView(rating: game.rating, size: 18)
                            Text(String(format: "%.1f", game.rating))
                                .font(.headline)
                                .foregroundColor(Color.adaptiveText)
                        }
                    }
                    
                    // Genre
                    HStack {
                        Label(game.genre, systemImage: "tag.fill")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveTextSecondary)
                    }
                    
                    // Platforms
                    if let platforms = game.platforms, !platforms.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Platforms")
                                .font(.headline)
                                .foregroundColor(Color.adaptiveText)
                            
                            FlowLayout(spacing: 8) {
                                ForEach(platforms, id: \.self) { platform in
                                    Text(platform)
                                        .font(.caption)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color(red: 0/255, green: 122/255, blue: 255/255).opacity(0.1))
                                        .foregroundColor(Color(red: 0/255, green: 122/255, blue: 255/255))
                                        .cornerRadius(12)
                                }
                            }
                        }
                    }
                    
                    // Description
                    VStack(alignment: .leading, spacing: 8) {
                        Text("About")
                            .font(.headline)
                            .foregroundColor(Color.adaptiveText)
                        
                        Text(game.description)
                            .font(.body)
                            .foregroundColor(Color.adaptiveTextSecondary)
                            .lineSpacing(4)
                    }
                    
                    Divider()
                        .padding(.vertical, 8)
                    
                    // Reviews Section
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Reviews")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(Color.adaptiveText)
                            
                            Spacer()
                            
                            Button(action: {
                                viewModel.showAddReview = true
                            }) {
                                Label("Add Review", systemImage: "plus.circle.fill")
                                    .font(.subheadline)
                                    .foregroundColor(Color(red: 0/255, green: 122/255, blue: 255/255))
                            }
                        }
                        
                        if viewModel.isLoading && viewModel.reviews.isEmpty {
                            HStack {
                                Spacer()
                                ProgressView()
                                Spacer()
                            }
                            .padding()
                        } else if viewModel.reviews.isEmpty {
                            Text("No reviews yet. Be the first to review!")
                                .font(.subheadline)
                                .foregroundColor(Color.adaptiveTextSecondary)
                                .padding()
                        } else {
                            ForEach(viewModel.reviews) { review in
                                ReviewCardView(review: review)
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
            }
        }
        .background(Color.adaptiveBackground)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $viewModel.showAddReview) {
            AddReviewView { rating, comment, completion in
                viewModel.addReview(rating: rating, comment: comment, completion: completion)
            }
        }
    }
}

// Review Card Component
struct ReviewCardView: View {
    let review: Review
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(review.username)
                    .font(.headline)
                    .foregroundColor(Color.adaptiveText)
                
                Spacer()
                
                RatingStarsView(rating: review.rating, size: 14)
            }
            
            Text(review.comment)
                .font(.body)
                .foregroundColor(Color.adaptiveTextSecondary)
                .lineSpacing(2)
            
            Text(formatDate(review.date))
                .font(.caption)
                .foregroundColor(Color.adaptiveTextSecondary)
        }
        .padding()
        .background(Color.adaptiveCardBackground)
        .cornerRadius(12)
    }
    
    private func formatDate(_ dateString: String) -> String {
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: dateString) else { return dateString }
        
        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .medium
        displayFormatter.timeStyle = .short
        return displayFormatter.string(from: date)
    }
}

// Flow Layout for wrapping tags
struct FlowLayout: Layout {
    var spacing: CGFloat = 8
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = FlowResult(in: proposal.replacingUnspecifiedDimensions().width, subviews: subviews, spacing: spacing)
        return result.size
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = FlowResult(in: bounds.width, subviews: subviews, spacing: spacing)
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + result.frames[index].minX, y: bounds.minY + result.frames[index].minY), proposal: .unspecified)
        }
    }
    
    struct FlowResult {
        var frames: [CGRect] = []
        var size: CGSize = .zero
        
        init(in maxWidth: CGFloat, subviews: Subviews, spacing: CGFloat) {
            var currentX: CGFloat = 0
            var currentY: CGFloat = 0
            var lineHeight: CGFloat = 0
            
            for subview in subviews {
                let size = subview.sizeThatFits(.unspecified)
                
                if currentX + size.width > maxWidth && currentX > 0 {
                    currentX = 0
                    currentY += lineHeight + spacing
                    lineHeight = 0
                }
                
                frames.append(CGRect(origin: CGPoint(x: currentX, y: currentY), size: size))
                lineHeight = max(lineHeight, size.height)
                currentX += size.width + spacing
            }
            
            self.size = CGSize(width: maxWidth, height: currentY + lineHeight)
        }
    }
}

#Preview {
    NavigationStack {
        GameDetailsView(game: Game(
            id: "1",
            title: "The Legend of Zelda",
            description: "An epic adventure game",
            genre: "Adventure",
            rating: 4.8,
            thumbnail: "https://via.placeholder.com/300x400",
            slideshow: ["https://via.placeholder.com/800x450", "https://via.placeholder.com/800x450"],
            platforms: ["Nintendo Switch"],
            style: ["Adventure", "Action"],
            createdAt: "2024-01-01"
        ))
    }
}
