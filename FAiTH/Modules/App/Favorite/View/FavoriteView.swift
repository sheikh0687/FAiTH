//
//  FavoriteView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/28/25.
//

import SwiftUI

struct FavoriteItem: Identifiable {
    let id = UUID()
    let title: String
    let body: String
}

struct FavoriteView: View {
    
    let items: [FavoriteItem] = [
        FavoriteItem(
            title: "What does the Bible teach about salvation by grace through faith?",
            body: "The Bible teaches that salvation is God's gracious gift, received through faith in Jesus Christ, not earned by human works..."
        ),
        FavoriteItem(
            title: "What does the Bible teach about salvation by grace through faith?",
            body: "The Bible teaches that salvation is God's gracious gift, received through faith in Jesus Christ, not earned by human works..."
        )
    ]
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                // MARK: Header
                AppHeaderView()
                
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(items) { item in
                            FavoriteCard(item: item)
                        }
                    }
                    .padding(.top, 16)      // same as HomeView
                    .padding(.bottom, 20)
                }
            }
            .padding(.horizontal, 16)      // match HomeView
            .ignoresSafeArea(.keyboard)
        }
    }
}

struct FavoriteCard: View {
    let item: FavoriteItem

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            IBLabel(text: item.title, font: .semibold(.subtitle))
            
            IBLabel(text: item.body, font: .medium(.description), color: .font)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.black.opacity(0.08), lineWidth: 1)
        )
//        .padding(.top, 20)
    }
}

#Preview {
    FavoriteView()
}
