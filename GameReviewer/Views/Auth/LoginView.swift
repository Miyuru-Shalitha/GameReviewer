//
//  LoginView.swift
//  GameReviewer
//

import SwiftUI

struct LoginView: View {
    @Environment(AuthViewModel.self) private var authViewModel
    @State private var email = ""
    @State private var password = ""
    @State private var showSignup = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    Spacer()
                        .frame(height: 40)
                    
                    // Logo/Title
                    VStack(spacing: 8) {
                        Image(systemName: "gamecontroller.fill")
                            .font(.system(size: 60))
                            .foregroundColor(Color(red: 0/255, green: 122/255, blue: 255/255))
                        
                        Text("GameReviewer")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(Color.adaptiveText)
                        
                        Text("Discover and review your favorite games")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveTextSecondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.bottom, 20)
                    
                    // Login Form
                    VStack(spacing: 16) {
                        // Email Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Email")
                                .font(.subheadline)
                                .foregroundColor(Color.adaptiveText)
                            
                            TextField("", text: $email)
                                .placeholder(when: email.isEmpty, placeholder: "Enter your email")
                                .textInputAutocapitalization(.never)
                                .keyboardType(.emailAddress)
                                .autocorrectionDisabled()
                                .padding()
                                .background(Color.adaptiveInputBackground)
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.adaptiveBorder, lineWidth: 1)
                                )
                        }
                        
                        // Password Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Password")
                                .font(.subheadline)
                                .foregroundColor(Color.adaptiveText)
                            
                            SecureField("", text: $password)
                                .placeholder(when: password.isEmpty, placeholder: "Enter your password")
                                .padding()
                                .background(Color.adaptiveInputBackground)
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.adaptiveBorder, lineWidth: 1)
                                )
                        }
                        
                        // Error Message
                        if let errorMessage = authViewModel.errorMessage {
                            Text(errorMessage)
                                .font(.caption)
                                .foregroundColor(Color(red: 255/255, green: 59/255, blue: 48/255))
                                .padding(.horizontal)
                        }
                        
                        // Login Button
                        Button(action: {
                            authViewModel.login(email: email, password: password)
                        }) {
                            HStack {
                                if authViewModel.isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                } else {
                                    Text("Login")
                                        .font(.headline)
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(red: 0/255, green: 122/255, blue: 255/255))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                        }
                        .disabled(authViewModel.isLoading)
                        .padding(.top, 8)
                        
                        // Signup Link
                        Button(action: {
                            showSignup = true
                        }) {
                            HStack(spacing: 4) {
                                Text("Don't have an account?")
                                    .foregroundColor(Color.adaptiveTextSecondary)
                                Text("Sign up")
                                    .foregroundColor(Color(red: 0/255, green: 122/255, blue: 255/255))
                                    .fontWeight(.semibold)
                            }
                            .font(.subheadline)
                        }
                        .padding(.top, 8)
                    }
                    .padding(.horizontal, 24)
                    
                    Spacer()
                }
            }
            .background(Color.adaptiveBackground)
            .navigationDestination(isPresented: $showSignup) {
                SignupView()
            }
        }
    }
}

#Preview {
    LoginView()
        .environment(AuthViewModel())
}
