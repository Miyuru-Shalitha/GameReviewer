//
//  AdminView.swift
//  GameReviewer
//

import SwiftUI

struct AdminView: View {
    @State private var viewModel = AdminViewModel()
    @State private var showSuccessAlert = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Title
                Text("Add New Game")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(Color.adaptiveText)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 8)
                
                // Form Fields
                VStack(spacing: 20) {
                    // Title Field
                    FormField(title: "Game Title", text: $viewModel.title, placeholder: "Enter game title")
                    
                    // Description Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Description")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveText)
                        
                        TextEditor(text: $viewModel.description)
                            .frame(height: 100)
                            .padding(8)
                            .background(Color.adaptiveInputBackground)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.adaptiveBorder, lineWidth: 1)
                            )
                            .foregroundColor(Color.adaptiveText)
                    }
                    
                    // Genre Field
                    FormField(title: "Genre", text: $viewModel.genre, placeholder: "e.g., Action, RPG, Adventure")
                    
                    // Rating Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Rating")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveText)
                        
                        HStack {
                            Slider(value: $viewModel.rating, in: 0...5, step: 0.5)
                            Text(String(format: "%.1f", viewModel.rating))
                                .font(.headline)
                                .foregroundColor(Color.adaptiveText)
                                .frame(width: 40)
                        }
                    }
                    
                    // Thumbnail URL
                    FormField(title: "Thumbnail URL", text: $viewModel.thumbnail, placeholder: "https://example.com/image.jpg")
                    
                    // Slideshow URLs
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Slideshow Images")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveText)
                        
                        ForEach(0..<viewModel.slideshow.count, id: \.self) { index in
                            TextField("", text: $viewModel.slideshow[index])
                                .placeholder(when: viewModel.slideshow[index].isEmpty, placeholder: "Image URL \(index + 1)")
                                .padding()
                                .background(Color.adaptiveInputBackground)
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.adaptiveBorder, lineWidth: 1)
                                )
                        }
                    }
                    
                    // Platforms
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Platforms")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveText)
                        
                        FlowLayout(spacing: 8) {
                            ForEach(viewModel.availablePlatforms, id: \.self) { platform in
                                Button(action: {
                                    viewModel.togglePlatform(platform)
                                }) {
                                    Text(platform)
                                        .font(.caption)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(viewModel.platforms.contains(platform) ? 
                                                   Color(red: 0/255, green: 122/255, blue: 255/255) : 
                                                   Color.adaptiveInputBackground)
                                        .foregroundColor(viewModel.platforms.contains(platform) ? 
                                                        .white : 
                                                        Color.adaptiveText)
                                        .cornerRadius(12)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(Color.adaptiveBorder, lineWidth: viewModel.platforms.contains(platform) ? 0 : 1)
                                        )
                                }
                            }
                        }
                    }
                    
                    // Styles
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Styles")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveText)
                        
                        FlowLayout(spacing: 8) {
                            ForEach(viewModel.availableStyles, id: \.self) { styleItem in
                                Button(action: {
                                    viewModel.toggleStyle(styleItem)
                                }) {
                                    Text(styleItem)
                                        .font(.caption)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(viewModel.style.contains(styleItem) ? 
                                                   Color(red: 0/255, green: 122/255, blue: 255/255) : 
                                                   Color.adaptiveInputBackground)
                                        .foregroundColor(viewModel.style.contains(styleItem) ? 
                                                        .white : 
                                                        Color.adaptiveText)
                                        .cornerRadius(12)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(Color.adaptiveBorder, lineWidth: viewModel.style.contains(styleItem) ? 0 : 1)
                                        )
                                }
                            }
                        }
                    }
                    
                    // Error Message
                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .font(.caption)
                            .foregroundColor(Color(red: 255/255, green: 59/255, blue: 48/255))
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color(red: 255/255, green: 59/255, blue: 48/255).opacity(0.1))
                            .cornerRadius(8)
                    }
                    
                    // Submit Button
                    Button(action: {
                        viewModel.addGame { success in
                            if success {
                                showSuccessAlert = true
                            }
                        }
                    }) {
                        HStack {
                            if viewModel.isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            } else {
                                Text("Add Game")
                                    .font(.headline)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0/255, green: 122/255, blue: 255/255))
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .disabled(viewModel.isLoading)
                }
            }
            .padding()
        }
        .background(Color.adaptiveBackground)
        .navigationTitle("Admin Panel")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Success", isPresented: $showSuccessAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Game added successfully!")
        }
    }
}

// Reusable Form Field Component
struct FormField: View {
    let title: String
    @Binding var text: String
    let placeholder: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .foregroundColor(Color.adaptiveText)
            
            TextField("", text: $text)
                .placeholder(when: text.isEmpty, placeholder: placeholder)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Color.adaptiveInputBackground)
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.adaptiveBorder, lineWidth: 1)
                )
        }
    }
}

#Preview {
    NavigationStack {
        AdminView()
    }
}
