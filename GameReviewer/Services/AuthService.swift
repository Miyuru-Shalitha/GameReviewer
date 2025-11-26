//
//  AuthService.swift
//  GameReviewer
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class AuthService {
    static let shared = AuthService()
    private let auth = Auth.auth()
    private let db = Firestore.firestore()
    
    private(set) var currentUser: User?
    
    private init() {
        // Load current user if authenticated
        if let firebaseUser = auth.currentUser {
            loadUserData(for: firebaseUser.uid)
        }
    }
    
    // MARK: - Authentication
    
    func isUserLoggedIn() -> Bool {
        return auth.currentUser != nil
    }
    
    func login(email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        auth.signIn(withEmail: email, password: password) { [weak self] authResult, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let userId = authResult?.user.uid else {
                completion(.failure(NSError(domain: "AuthService", code: -1, userInfo: [NSLocalizedDescriptionKey: "User ID not found"])))
                return
            }
            
            self?.loadUserData(for: userId) { result in
                switch result {
                case .success(let user):
                    self?.currentUser = user
                    completion(.success(user))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        }
    }
    
    func signup(username: String, email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        auth.createUser(withEmail: email, password: password) { [weak self] authResult, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let userId = authResult?.user.uid else {
                completion(.failure(NSError(domain: "AuthService", code: -1, userInfo: [NSLocalizedDescriptionKey: "User ID not found"])))
                return
            }
            
            // Save user data to Firestore
            let userData: [String: Any] = [
                "username": username,
                "email": email,
                "createdAt": ISO8601DateFormatter().string(from: Date())
            ]
            
            self?.db.collection("users").document(userId).setData(userData) { error in
                if let error = error {
                    completion(.failure(error))
                    return
                }
                
                let isAdmin = email == "david@test.com"
                let user = User(uid: userId, email: email, username: username, isAdmin: isAdmin, createdAt: userData["createdAt"] as! String)
                self?.currentUser = user
                completion(.success(user))
            }
        }
    }
    
    func logout(completion: @escaping (Result<Void, Error>) -> Void) {
        do {
            try auth.signOut()
            currentUser = nil
            completion(.success(()))
        } catch {
            completion(.failure(error))
        }
    }
    
    // MARK: - User Data
    
    private func loadUserData(for userId: String, completion: ((Result<User, Error>) -> Void)? = nil) {
        db.collection("users").document(userId).getDocument { [weak self] document, error in
            if let error = error {
                completion?(.failure(error))
                return
            }
            
            guard let document = document, document.exists, let data = document.data() else {
                completion?(.failure(NSError(domain: "AuthService", code: -1, userInfo: [NSLocalizedDescriptionKey: "User data not found"])))
                return
            }
            
            let email = self?.auth.currentUser?.email ?? ""
            let isAdmin = email == "david@test.com"
            
            let user = User(
                uid: userId,
                email: email,
                username: data["username"] as? String ?? "",
                isAdmin: isAdmin,
                createdAt: data["createdAt"] as? String ?? ""
            )
            
            self?.currentUser = user
            completion?(.success(user))
        }
    }
}
