//
//  LoginView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/22/25.
//

import SwiftUI

struct LoginView: View {
    
    @State private var txtEmail: String = ""
    @State private var txtPassword: String = ""
    @State private var clickOnSignup: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Soft gradient background
                Color.bg
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 32) {
                        // Logo in soft card
                        VStack(spacing: 16) {
                            Image(.logo)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 200, height: 120, alignment: .center)
                            
                            IBLabel (
                                text: "Welcome",
                                font: .semibold(.largeHeadLine)
                            )
                            
                            IBLabel (
                                text: "AI‑powered theology, Bible reading, and spiritual guidance in one place.",
                                font: .regular(.description),
                                color: .font
                            )
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)
                        }
                        
                        // Auth card
                        VStack(spacing: 16) {
                            
                            VStack(alignment: .leading, spacing: 4) {
                                IBLabel(text: "Email Address", font: .regular(.title))
                                IBTextField(placeholder: "Enter Email Address", text: $txtEmail, keyboardType: .emailAddress)
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                IBLabel(text: "Password", font: .regular(.title))
                                IBSecureTextField(placeholder: "Enter Password", text: $txtPassword)
                            }
                            
                            HStack {
                                Spacer()
                                Button {
                                    
                                } label: {
                                    IBLabel (
                                        text: "Forget Password?",
                                        font: .medium(.subtitle),
                                        color: .font
                                    )
                                }
                            }
                            
                            IBSubmitButton(buttonText: "Login", font: .bold(.description)) {
                                let window = UIApplication.shared.connectedScenes.flatMap { ($0 as? UIWindowScene)?.windows ?? [] }.first{ $0.isKeyWindow}
                                window?.rootViewController = UIHostingController(rootView: NavigationStack {
                                    LaunchDashboardView()
                                })
                            }
                            
                            HStack(spacing: 12) {
                                Rectangle()
                                    .fill(Color.gray.opacity(0.5))
                                    .frame(height: 0.5)
                                
                                IBLabel(
                                    text: "Or",
                                    font: .regular(.caption),
                                    color: .font
                                )
                                
                                Rectangle()
                                    .fill(Color.gray.opacity(0.5))
                                    .frame(height: 0.5)
                            }
                            
                            // Social Login
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Button {
                                    // TODO: trigger Google sign‑in
                                    let window = UIApplication.shared.connectedScenes.flatMap { ($0 as? UIWindowScene)?.windows ?? [] }.first{ $0.isKeyWindow}
                                    window?.rootViewController = UIHostingController(rootView: NavigationStack {
                                        LaunchDashboardView()
                                    })
                                } label: {
                                    HStack(spacing: 10) {
                                        Image("google") // 24x24 asset
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 24, height: 24)
                                        
                                        IBLabel(
                                            text: "Continue with Google",
                                            font: .semibold(.description)
                                        )
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background (
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.bg)
                                    )
                                    .overlay (
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.border, lineWidth: 0.5)
                                    )
                                    .shadow(color: .black.opacity(0.04), radius: 6, x: 0, y: 3)
                                }
                                .buttonStyle(.plain)
                                
                                Button {
                                    let window = UIApplication.shared.connectedScenes.flatMap { ($0 as? UIWindowScene)?.windows ?? [] }.first{ $0.isKeyWindow}
                                    window?.rootViewController = UIHostingController(rootView: NavigationStack {
                                        LaunchDashboardView()
                                    })
                                    
                                } label: {
                                    HStack(spacing: 10) {
                                        Image("Apple Logo")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 24, height: 24)
                                        
                                        IBLabel (
                                            text: "Continue with Apple",
                                            font: .semibold(.description)
                                        )
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background (
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.bg)
                                    )
                                    .overlay (
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.border, lineWidth: 0.5)
                                    )
                                    .shadow(color: .black.opacity(0.04),radius: 6, x: 0, y: 3)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity)
                        .background (
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color("secondary_bg"))
                        )
                        .overlay (
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.border, lineWidth: 0.5)
                        )
                        .shadow(color: .black.opacity(0.04), radius: 6, x: 0, y: 3)
                        .padding(.horizontal, 16)
                        
                        Spacer()
                        
                        // Footer: terms + sign up
                        VStack(spacing: 8) {
                            HStack(spacing: 4) {
                                Text("Don’t have an account?")
                                    .font(.customfont(.regular, fontSize: 14))
                                    .foregroundColor(.font)
                                
                                Button("Sign up") {
                                    clickOnSignup.toggle()
                                }
                                .font(.customfont(.regular, fontSize: 14))
                                .foregroundColor(.colorButton)
                            }
                            
                            //                            Text("By continuing you agree to FAiTH’s Terms & Privacy Policy.")
                            //                                .font(.customfont(.regular, fontSize: 11))
                            //                                .foregroundColor(.gray)
                            //                                .multilineTextAlignment(.center)
                            //                                .padding(.horizontal, 32)
                        }
                        .padding(.bottom, 20)
                    }
                    .frame(maxWidth: .infinity)
                }
                .scrollBounceBehavior(.basedOnSize)
                .scrollDismissesKeyboard(.interactively)
            }
            .sheet(isPresented: $clickOnSignup) {
                SignupView()
            }
        }
    }
}

#Preview {
    LoginView()
}
