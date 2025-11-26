//
//  AddReviewView.swift
//  GameReviewer
//

import SwiftUI

struct AddReviewView: View {
    @Environment(\.dismiss) var dismiss
    @State private var rating: Double = 5.0
    @State private var comment: String = ""
    @State private var isSubmitting = false
    
    let onSubmit: (Double, String, @escaping (Bool) -> Void) -> Void
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Rating Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Rating")
                            .font(.headline)
                            .foregroundColor(Color.adaptiveText)
                        
                        HStack {
                            Spacer()
                            InteractiveRatingStarsView(rating: $rating, size: 40)
                            Spacer()
                        }
                        
                        Text("\(Int(rating)) out of 5 stars")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveTextSecondary)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                    .padding()
                    .background(Color.adaptiveCardBackground)
                    .cornerRadius(12)
                    
                    // Comment Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Review")
                            .font(.headline)
                            .foregroundColor(Color.adaptiveText)
                        
                        TextEditor(text: $comment)
                            .frame(height: 150)
                            .padding(8)
                            .background(Color.adaptiveInputBackground)
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.adaptiveBorder, lineWidth: 1)
                            )
                            .foregroundColor(Color.adaptiveText)
                        
                        if comment.isEmpty {
                            Text("Share your thoughts about this game...")
                                .foregroundColor(Color.adaptiveTextSecondary)
                                .font(.subheadline)
                        }
                    }
                    .padding()
                    .background(Color.adaptiveCardBackground)
                    .cornerRadius(12)
                    
                    // Submit Button
                    Button(action: submitReview) {
                        HStack {
                            if isSubmitting {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            } else {
                                Text("Submit Review")
                                    .font(.headline)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0/255, green: 122/255, blue: 255/255))
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .disabled(isSubmitting || comment.isEmpty)
                    .opacity(comment.isEmpty ? 0.6 : 1.0)
                }
                .padding()
            }
            .background(Color.adaptiveBackground)
            .navigationTitle("Add Review")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func submitReview() {
        isSubmitting = true
        
        onSubmit(rating, comment) { success in
            isSubmitting = false
            if success {
                dismiss()
            }
        }
    }
}

#Preview {
    AddReviewView { rating, comment, completion in
        print("Rating: \(rating), Comment: \(comment)")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            completion(true)
        }
    }
}
