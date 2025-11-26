//
//  SignupView.swift
//  GameReviewer
//

import SwiftUI

struct SignupView: View {
    @Environment(AuthViewModel.self) private var authViewModel
    @Environment(\.dismiss) var dismiss
    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Spacer()
                    .frame(height: 20)
                
                // Title
                VStack(spacing: 8) {
                    Text("Create Account")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(Color.adaptiveText)
                    
                    Text("Join the gaming community")
                        .font(.subheadline)
                        .foregroundColor(Color.adaptiveTextSecondary)
                }
                .padding(.bottom, 20)
                
                // Signup Form
                VStack(spacing: 16) {
                    // Username Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Username")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveText)
                        
                        TextField("", text: $username)
                            .placeholder(when: username.isEmpty, placeholder: "Choose a username")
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
                            .placeholder(when: password.isEmpty, placeholder: "Create a password")
                            .padding()
                            .background(Color.adaptiveInputBackground)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.adaptiveBorder, lineWidth: 1)
                            )
                        
                        Text("Must be at least 6 characters")
                            .font(.caption)
                            .foregroundColor(Color.adaptiveTextSecondary)
                    }
                    
                    // Confirm Password Field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Confirm Password")
                            .font(.subheadline)
                            .foregroundColor(Color.adaptiveText)
                        
                        SecureField("", text: $confirmPassword)
                            .placeholder(when: confirmPassword.isEmpty, placeholder: "Confirm your password")
                            .padding()
                            .background(Color.adaptiveInputBackground)
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.adaptiveBorder, lineWidth: 1)
                            )
                        
                        if !confirmPassword.isEmpty && password != confirmPassword {
                            Text("Passwords do not match")
                                .font(.caption)
                                .foregroundColor(Color(red: 255/255, green: 59/255, blue: 48/255))
                        }
                    }
                    
                    // Error Message
                    if let errorMessage = authViewModel.errorMessage {
                        Text(errorMessage)
                            .font(.caption)
                            .foregroundColor(Color(red: 255/255, green: 59/255, blue: 48/255))
                            .padding(.horizontal)
                    }
                    
                    // Signup Button
                    Button(action: {
                        authViewModel.signup(username: username, email: email, password: password)
                    }) {
                        HStack {
                            if authViewModel.isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            } else {
                                Text("Sign Up")
                                    .font(.headline)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 0/255, green: 122/255, blue: 255/255))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(authViewModel.isLoading || password != confirmPassword || password.isEmpty)
                    .opacity((password != confirmPassword || password.isEmpty) ? 0.6 : 1.0)
                    .padding(.top, 8)
                    
                    // Login Link
                    Button(action: {
                        dismiss()
                    }) {
                        HStack(spacing: 4) {
                            Text("Already have an account?")
                                .foregroundColor(Color.adaptiveTextSecondary)
                            Text("Login")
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
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        SignupView()
            .environment(AuthViewModel())
    }
}
