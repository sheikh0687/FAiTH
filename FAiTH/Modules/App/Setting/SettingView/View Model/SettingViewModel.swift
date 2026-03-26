//
//  SettingViewModel.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import Foundation
import SwiftUICore

class SettingViewModel: ObservableObject {
    
    @Published var sections: [SettingModel] = []
    @Published var tapOnShekels = false
    @Published var tapOnChangePassword = false

    func destinationView(for setting: Setting) -> AnyView {
        switch setting {
        case .shekels:
            return AnyView(ShekelsView())
        case .tabooTopics:
            return AnyView(TabooTopicView())
        case .whyFaithAi:
            return AnyView(TermsConditionView())
        case .bibleSchool:
            return AnyView(TheologySchooleView())
        case .music:
           return AnyView(MusicLibraryView())
        case .bibleReading:
           return AnyView(BibleDashboardView())
        case .bibleGames:
            return AnyView(BibleGameDashboardView())
        default:
            return AnyView(EmptyView())
        }
    }
}
