//
//  BibleReadingView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/2/25.
//

import SwiftUI

struct BibleDashboardView: View {
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 10) {
                    BibleMenuRow (
                        systemImage: "book",
                        title: "Read Bible"
                    ) {
                        BibleReadingView()
                    }
                    
                    BibleMenuRow (
                        systemImage: "cross",
                        title: "What Jesus Said"
                    ) {
                        JesusSaidView()
                    }
                    
                    BibleMenuRow (
                        systemImage: "heart",
                        title: "My Favorites"
                    ) {
                        SavedVerseView()
                    }
                    
                    BibleMenuRow (
                        systemImage: "calendar",
                        title: "Reading Plan"
                    ) {
                        ReadingPlanView()
                    }
                    
                    BibleMenuRow (
                        systemImage: "figure.2.and.child.holdinghands",
                        title: "3D Bible Stories",
                        showKidsBadge: true
                    ) {
                        BibleStoryView()
                    }
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 12)
                .background (
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.secondaryBg)
                )
                .overlay (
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
        .navigationTitle("Bible")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                IBBackButton()
            }
        }
    }
}

struct BibleMenuRow<Destination: View>: View {
    
    let systemImage: String
    let title: String
    var showKidsBadge: Bool = false
    let destination: Destination
    
    init(systemImage: String,
         title: String,
         showKidsBadge: Bool = false,
         @ViewBuilder destination: () -> Destination) {
        self.systemImage = systemImage
        self.title = title
        self.showKidsBadge = showKidsBadge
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
                
                IBLabel (
                    text: title,
                    font: .medium(.description)
                )
                
                if showKidsBadge {
                    Spacer(minLength: 4)
                    
                    IBLabel (
                        text: "KIDS",
                        font: .semibold(.caption),
                        color: .white
                    )
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background (
                        Capsule().fill(Color.blue)
                    )
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
            }
            .frame(maxWidth: .infinity, minHeight: 45)
        }
    }
}


#Preview {
    BibleDashboardView()
    
}
