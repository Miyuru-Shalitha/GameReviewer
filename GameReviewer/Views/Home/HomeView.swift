//
//  HomeView.swift
//  GameReviewer
//

import SwiftUI

struct HomeView: View {
    @Environment(AuthViewModel.self) private var authViewModel
    @State private var viewModel = HomeViewModel()
    @State private var showProfile = false
    @State private var showAdmin = false
    
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search Bar
                SearchBarView(searchText: $viewModel.searchText)
                
                // Games Grid
                ScrollView {
                    if viewModel.isLoading && viewModel.games.isEmpty {
                        // Loading State
                        VStack(spacing: 16) {
                            ProgressView()
                                .scaleEffect(1.5)
                            Text("Loading games...")
                                .foregroundColor(Color.adaptiveTextSecondary)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(.top, 100)
                    } else if viewModel.filteredGames.isEmpty {
                        // Empty State
                        VStack(spacing: 16) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 60))
                                .foregroundColor(Color.adaptiveTextSecondary)
                            Text("No games found")
                                .font(.headline)
                                .foregroundColor(Color.adaptiveText)
                            Text("Try a different search term")
                                .font(.subheadline)
                                .foregroundColor(Color.adaptiveTextSecondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 100)
                    } else {
                        LazyVGrid(columns: columns, spacing: 20) {
                            ForEach(viewModel.filteredGames) { game in
                                NavigationLink(destination: GameDetailsView(game: game)) {
                                    GameCardView(game: game)
                                        .frame(height: 270)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(16)
                    }
                }
                .refreshable {
                    viewModel.refreshGames()
                }
            }
            .background(Color.adaptiveBackground)
            .navigationTitle("Games")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack(spacing: 16) {
                        if let user = authViewModel.currentUser, user.isAdmin {
                            Button(action: {
                                showAdmin = true
                            }) {
                                Image(systemName: "gearshape")
                                    .foregroundColor(Color(red: 0/255, green: 122/255, blue: 255/255))
                            }
                        }
                        
                        Button(action: {
                            showProfile = true
                        }) {
                            Image(systemName: "person.circle")
                                .foregroundColor(Color(red: 0/255, green: 122/255, blue: 255/255))
                        }
                    }
                }
            }
            .navigationDestination(isPresented: $showProfile) {
                ProfileView()
            }
            .navigationDestination(isPresented: $showAdmin) {
                AdminView()
            }
        }
    }
}

#Preview {
    HomeView()
        .environment(AuthViewModel())
}
