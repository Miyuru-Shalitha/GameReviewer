//
//  ProfileViewModel.swift
//  GameReviewer
//

import Foundation
import SwiftUI

@Observable
class ProfileViewModel {
    var user: User?
    var isLoading = false
    var errorMessage: String?
    
    init() {
        loadUser()
    }
    
    func loadUser() {
        user = AuthService.shared.currentUser
    }
    
    func logout(completion: @escaping () -> Void) {
        isLoading = true
        
        AuthService.shared.logout { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success:
                    completion()
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
