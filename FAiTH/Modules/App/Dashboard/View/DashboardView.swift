//
//  DashboardView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/27/25.
//

import SwiftUI
import UIKit

struct DashboardView: View {
    @State private var selectionTab: tabs = .home
    @Environment(\.colorScheme) var colorScheme
    
    var body: some View {
        TabView(selection: $selectionTab) {
            NavigationStack {
                HomeView()
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            .tag(tabs.home)
            
            FavoriteView()
                .tabItem {
                    Label("Favorite", systemImage: "heart.fill")
                }
                .tag(tabs.favorite) // Add missing tag
            
            NavigationStack {
                SettingView()
            }
            .tabItem {
                Label("Settings", systemImage: "gear")
            }
            .tag(tabs.settings)
        }
        .accentColor(.colorButton)
        .toolbarColorScheme(.light, for: .tabBar)
        .environment(\.horizontalSizeClass, .compact)
        .onChange(of: colorScheme) { _ in
            updateTabBarAppearance()
        }
        .onAppear {
            updateTabBarAppearance()
        }
        .navigationBarBackButtonHidden(true)
    }
    
    private func updateTabBarAppearance() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        
        // Background and shadow using your secondaryBg
        appearance.backgroundColor = UIColor(named: "bg")
        appearance.shadowColor = UIColor(named: "bg")?.withAlphaComponent(0.8)
        
        // Item colors via tintColor properties (handles selected/unselected automatically)
        UITabBar.appearance().tintColor = UIColor(named: "TabBarSelected")
        UITabBar.appearance().unselectedItemTintColor = UIColor(named: "TabBarUnselected")
        
        // Apply appearance
        UITabBar.appearance().standardAppearance = appearance
        if #available(iOS 15.0, *) {
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}

#Preview {
    DashboardView()
        .preferredColorScheme(.dark) // Preview dark mode
}

#Preview {
    DashboardView()
}
