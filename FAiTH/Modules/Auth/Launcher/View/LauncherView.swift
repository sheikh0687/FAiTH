//
//  LauncherView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/26/25.
//

import SwiftUI

struct LauncherView: View {
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack(alignment: .center) {
                Image(.logo)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200, alignment: .center)

                VStack(spacing: 8) {
                    IBLabel(text: "Welcome to Closed Faith AI", font: .bold(.row))
                    IBLabel(text: "Discover an AI experience built on Biblical wisdom—designed to guide, inspire, and support you with faith-aligned answers.", font: .regular(.title))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.font)
                        .opacity(0.78)
                }
                
                Spacer()
                                
                IBButtonWithImageAndBackground(imageName: "right-arrow", buttonText: "Get Started") {
                    let window = UIApplication.shared.connectedScenes.flatMap { ($0 as? UIWindowScene)?.windows ?? [] }.first{ $0.isKeyWindow}
                    window?.rootViewController = UIHostingController(rootView: LoginView())
                }
                .padding(.all, 16)
                IBLabel(text: "By logging in you must agree to our Terms and conditions & Privacy Policy", font: .regular(.caption))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 16)
        }
    }
}

#Preview {
    LauncherView()
}
