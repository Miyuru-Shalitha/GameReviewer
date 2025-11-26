//
//  ProfileView.swift
//  GameReviewer
//

import SwiftUI

struct ProfileView: View {
    @Environment(AuthViewModel.self) private var authViewModel
    @Environment(ThemeManager.self) private var themeManager
    @Environment(\.dismiss) var dismiss
    @State private var viewModel = ProfileViewModel()
    @State private var showLogoutConfirmation = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Profile Header
                VStack(spacing: 16) {
                    // Profile Icon
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 100))
                        .foregroundColor(Color(red: 0/255, green: 122/255, blue: 255/255))
                    
                    // User Info
                    if let user = viewModel.user {
                        VStack(spacing: 8) {
                            Text(user.username)
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(Color.adaptiveText)
                            
                            Text(user.email)
                                .font(.subheadline)
                                .foregroundColor(Color.adaptiveTextSecondary)
                            
                            if user.isAdmin {
                                Text("Admin")
                                    .font(.caption)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 4)
                                    .background(Color(red: 0/255, green: 122/255, blue: 255/255).opacity(0.1))
                                    .foregroundColor(Color(red: 0/255, green: 122/255, blue: 255/255))
                                    .cornerRadius(12)
                            }
                        }
                    }
                }
                .padding(.top, 20)
                
                // Settings Section
                VStack(spacing: 0) {
                    // Theme Toggle
                    HStack {
                        Label("Dark Mode", systemImage: "moon.fill")
                            .foregroundColor(Color.adaptiveText)
                        
                        Spacer()
                        
                        Toggle("", isOn: Binding(
                            get: { themeManager.isDarkMode },
                            set: { _ in themeManager.toggleTheme() }
                        ))
                        .labelsHidden()
                    }
                    .padding()
                    .background(Color.adaptiveCardBackground)
                    
                    Divider()
                        .padding(.leading, 16)
                    
                    // Account Created
                    if let user = viewModel.user {
                        HStack {
                            Label("Member Since", systemImage: "calendar")
                                .foregroundColor(Color.adaptiveText)
                            
                            Spacer()
                            
                            Text(formatDate(user.createdAt))
                                .foregroundColor(Color.adaptiveTextSecondary)
                        }
                        .padding()
                        .background(Color.adaptiveCardBackground)
                    }
                }
                .cornerRadius(12)
                .padding(.horizontal, 16)
                
                // Logout Button
                Button(action: {
                    showLogoutConfirmation = true
                }) {
                    HStack {
                        if viewModel.isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Label("Logout", systemImage: "arrow.right.square")
                                .font(.headline)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(red: 255/255, green: 59/255, blue: 48/255))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .disabled(viewModel.isLoading)
                .padding(.horizontal, 16)
                .padding(.top, 20)
                
                Spacer()
            }
        }
        .background(Color.adaptiveBackground)
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Logout", isPresented: $showLogoutConfirmation) {
            Button("Cancel", role: .cancel) { }
            Button("Logout", role: .destructive) {
                viewModel.logout {
                    dismiss()
                }
            }
        } message: {
            Text("Are you sure you want to logout?")
        }
        .onAppear {
            viewModel.loadUser()
        }
    }
    
    private func formatDate(_ dateString: String) -> String {
        let formatter = ISO8601DateFormatter()
        guard let date = formatter.date(from: dateString) else { return dateString }
        
        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .medium
        return displayFormatter.string(from: date)
    }
}

#Preview {
    NavigationStack {
        ProfileView()
            .environment(AuthViewModel())
            .environment(ThemeManager.shared)
    }
}
