//
//  SearchBarView.swift
//  GameReviewer
//

import SwiftUI

struct SearchBarView: View {
    @Binding var searchText: String
    @FocusState private var isFocused: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(Color.adaptiveTextSecondary)
                .font(.system(size: 16))
            
            TextField("", text: $searchText)
                .placeholder(when: searchText.isEmpty, placeholder: "Search games...")
                .foregroundColor(Color.adaptiveText)
                .focused($isFocused)
            
            if !searchText.isEmpty {
                Button(action: {
                    searchText = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(Color.adaptiveTextSecondary)
                        .font(.system(size: 16))
                }
                .transition(.scale.combined(with: .opacity))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.adaptiveInputBackground)
        .cornerRadius(10)
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .animation(.easeInOut(duration: 0.2), value: searchText.isEmpty)
    }
}

#Preview {
    VStack {
        SearchBarView(searchText: .constant(""))
        SearchBarView(searchText: .constant("Zelda"))
    }
    .padding()
}
