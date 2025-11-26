//
//  RatingStarsView.swift
//  GameReviewer
//

import SwiftUI

struct RatingStarsView: View {
    let rating: Double
    let size: CGFloat
    let maxRating: Int = 5
    
    var body: some View {
        HStack(spacing: 2) {
            ForEach(0..<maxRating, id: \.self) { index in
                Image(systemName: starType(for: index))
                    .foregroundColor(Color(red: 255/255, green: 215/255, blue: 0/255))
                    .font(.system(size: size))
            }
        }
    }
    
    private func starType(for index: Int) -> String {
        let fillAmount = rating - Double(index)
        
        if fillAmount >= 1.0 {
            return "star.fill"
        } else if fillAmount >= 0.5 {
            return "star.leadinghalf.filled"
        } else {
            return "star"
        }
    }
}

// Interactive version for selecting rating
struct InteractiveRatingStarsView: View {
    @Binding var rating: Double
    let size: CGFloat
    let maxRating: Int = 5
    
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<maxRating, id: \.self) { index in
                Button(action: {
                    rating = Double(index + 1)
                }) {
                    Image(systemName: index < Int(rating) ? "star.fill" : "star")
                        .foregroundColor(Color(red: 255/255, green: 215/255, blue: 0/255))
                        .font(.system(size: size))
                }
            }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        RatingStarsView(rating: 4.5, size: 20)
        RatingStarsView(rating: 3.0, size: 16)
        RatingStarsView(rating: 5.0, size: 24)
        
        InteractiveRatingStarsView(rating: .constant(3.0), size: 30)
    }
    .padding()
}
