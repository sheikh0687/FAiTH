//
//  TopTabModel.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/27/25.
//

import SwiftUI

enum FaithTab: String, CaseIterable {
    case simplyPut = "Simply Put"
    case theologian = "Theologian"
    case angelCounselor = "Angel Counselor"
    case business = "Business"
}

struct TopTabMenu: View {
    @Binding var selectedTab: FaithTab

    var body: some View {
        HStack(spacing: 0) {
            TabButton(tab: .simplyPut, selectedTab: $selectedTab, icon: "sparkles")
            TabButton(tab: .theologian, selectedTab: $selectedTab, icon: "graduationcap")
            TabButton(tab: .angelCounselor, selectedTab: $selectedTab, icon: "heart")
            TabButton(tab: .business, selectedTab: $selectedTab, icon: "briefcase")
        }
        .background(Color(.secondaryBg))
        .clipShape(RoundedRectangle(cornerRadius: 8))
//        .padding(.top, 8)
    }
}

struct TabButton: View {
    
    let tab: FaithTab
    @Binding var selectedTab: FaithTab
    let icon: String

    var isSelected: Bool { selectedTab == tab }

    var body: some View {
        Button(action: { selectedTab = tab }) {
            HStack {
                Text(tab.rawValue)
                    .font(.semibold(.note))
            }
            .foregroundColor(isSelected ? .white : .font)
            .padding(.vertical, 10)
            .padding(.horizontal, 18)
            .background(isSelected ? .colorButton : .secondaryBg)
            .cornerRadius(6)
        }
    }
}

