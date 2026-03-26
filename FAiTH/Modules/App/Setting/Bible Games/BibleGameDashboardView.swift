//
//  BibleGameDashboardView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/17/25.
//

import SwiftUI

struct BibleGameDashboardView: View {
    
    var body: some View {
         ZStack {
            Color.bg.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 10) {
                    
                    BibleGameMenu (
                        systemImage: "plus.rectangle.on.rectangle",
                        title: "Bible Trivia",
                        badgeText: "New",
                        badgeColors: [.green]
                    ) {
                        BibleTriviaView()
                    }
                    
                    BibleGameMenu (
                        systemImage: "puzzlepiece.extension",
                        title: "Bible Blast",
                        badgeText: "New",
                        badgeColors: [.purple, .pink]
                    ) {
                        BibleBlastView()
                    }
                    
                    BibleGameMenu (
                        systemImage: "square.grid.3x3",
                        title: "Bible Blocks",
                        badgeText: "New",
                        badgeColors: [.orange]
                    ) {
                        
                    }
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 12)
                .background (
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.secondaryBg)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.border, lineWidth: 1)
                )
                .padding(.top, 20)
                
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
        }
        .navigationBarBackButtonHidden(true)
        .navigationTitle("Bible Games")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                IBBackButton()
            }
        }
    }
}

struct BibleGameMenu<Destination: View>: View {
    
    let systemImage: String
    let title: String
    var badgeText: String? = nil
    var badgeColors: [Color] = []
    let destination: Destination
    
    init(systemImage: String,
         title: String,
         badgeText: String? = nil,
         badgeColors: [Color] = [],
         @ViewBuilder destination: () -> Destination) {
        self.systemImage = systemImage
        self.title = title
        self.badgeText = badgeText
        self.badgeColors = badgeColors
        self.destination = destination()
    }
    
    
    var body: some View {
        NavigationLink {
            destination
        } label: {
            HStack(spacing: 8) {
                Image(systemName: systemImage)
                    .font(.system(size: 14))
                    .foregroundColor(.primary)
                
                IBLabel(text: title,
                        font: .medium(.description),
                        color: .primaryFont
                )
                
                if let badgeText, !badgeColors.isEmpty {
                    Spacer(minLength: 4)
                    
                    IBLabel(text: badgeText,
                            font: .semibold(.caption),
                            color: .white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(
                        Capsule().fill(
                            LinearGradient(
                                colors: badgeColors,
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                    )
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
            }
            .frame(maxWidth: .infinity, minHeight: 45)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    BibleGameDashboardView()
}
