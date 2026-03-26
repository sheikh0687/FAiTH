//
//  SettingView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/28/25.
//

import SwiftUI

struct SettingView: View {
    
    @StateObject var settingViewModel = SettingViewModel()
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            VStack(spacing: 8) {
                AppHeaderView()
                HStack {
                    IBLabel(text: "Settings", font: .medium(.heavyLarge))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
                settingList
            }
            .padding(.all, 8)
        }
    }
}

extension SettingView {
    
    private var settingList: some View {
        ScrollView {
            VStack(spacing: 0) {
                ForEach(Setting.allCases) { setting in
                    NavigationLink {
                        settingViewModel.destinationView(for: setting)
                    } label: {
                        HStack {
                            Image(systemName: setting.icon)
                                .foregroundColor(.gray)
                                .frame(width: 24, height: 24)
                            IBLabel(text: setting.id, font: .medium(.subtitle))
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding()
                    }
                    .frame(height: 45)
                    if setting != .logout {
                        Divider() // adds separator line
                    }
                }
            }
            .background (
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color(red: 0.91, green: 0.91, blue: 0.91), lineWidth: 1)
            )
            .background(.secondaryBg)
            .padding(.horizontal, 16)
        }
    }
}

#Preview {
    SettingView()
}
