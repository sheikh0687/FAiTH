//
//  SignupView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/22/25.
//

import SwiftUI

struct SignupView: View {
    
    @State private var txtUsername: String = ""
    @State private var txtEmailAddress: String = ""
    @State private var txtContactNumber: String = ""
    @State private var txtPassword: String = ""
    @State private var txtConfirmPassword: String = ""
    
    @State private var isPaswordVisible = false
    @State private var isConfirmPasswordVisible = false
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack(alignment: .center) {
                IBSeparatorLineComponent(width: 50, height: 3)
                    .cornerRadius(4)
                    .padding(.top, 4)
                
                VStack(spacing: -30) {
                    Image(.logo)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200, alignment: .center)
                }
                
                VStack(alignment: .leading, spacing: 16)  {
                    VStack(alignment: .leading, spacing: 4) {
                        IBLabel(text: "Username", font: .regular(.title))
                        IBTextField(placeholder: "Please enter Username", text: $txtUsername)
                    }
                    VStack(alignment: .leading, spacing: 4) {
                        IBLabel(text: "Email", font: .regular(.title))
                        IBTextField(placeholder: "Please enter email address", text: $txtEmailAddress)
                    }
                    VStack(alignment: .leading, spacing: 4) {
                        IBLabel(text: "Password", font: .regular(.title))
                        IBTextField(placeholder: "Please enter the password", text: $txtPassword)
                    }
                    VStack(alignment: .leading, spacing: 4) {
                        IBLabel(text: "Confirm Password", font: .regular(.title))
                        IBTextField(placeholder: "Please confirm the password", text: $txtConfirmPassword)
                    }
                    
                    IBSubmitButton(buttonText: "Create account")
                        .padding(.top, 16)
                }
                .padding(.all, 16)
                .background (
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color("secondary_bg"))
                )
                .overlay (
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.border, lineWidth: 0.5)
                )
                .shadow(color: .black.opacity(0.04), radius: 6, x: 0, y: 3)

                HStack {
                    Text("Already have an Account?")
                        .font(.customfont(.regular, fontSize: 14))
                        .foregroundColor(.gray)
                    Button("Sign in") {
                        
                    }
                    .font(.customfont(.regular, fontSize: 14))
                    .foregroundColor(.font)
                }
            }
            .padding(.horizontal, 16)
        } // ZSTACK
    }
}

#Preview {
    SignupView()
}
