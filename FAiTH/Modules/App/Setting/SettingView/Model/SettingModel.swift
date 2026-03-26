//
//  SettingModel.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import Foundation

struct SettingModel: Identifiable {
    
    let id = UUID()
    let title: String
    let options: [SettingOption]
}

struct SettingOption: Identifiable {
    
    let id = UUID()
    let title: String
    let systemIcon: String
    let action: () -> Void
}

enum Setting: String, CaseIterable, Identifiable {
    
    case profile = "Profile"
    case changePassword = "Change Password"
    case shekels = "Shekels"
    case bibleReading = "Bible Reading"
//    case dashboard = "Dashboard"
    case bibleSchool = "Theology Bible School"
    case bibleGames = "Bible Games"
    case tabooTopics = "Taboo Topics Forum"
    case whyFaithAi = "Why Choose Faith Ai?"
    case music = "Music Library"
    case logout = "Logout"
//    case followUs = "Follow Us"
    
    var id: String { self.rawValue }
}

extension Setting {
    var icon: String {
        switch self {
        case .profile: return "person.crop.circle"
        case .changePassword: return "lock.fill"
        case .shekels: return "bolt.circle"
//        case .dashboard: return "bolt.circle.fill"
        case .bibleReading: return "book"
        case .bibleSchool: return "graduationcap"
        case .bibleGames: return "gamecontroller"
        case .tabooTopics: return "person.2"
        case .whyFaithAi: return "at"
        case .music: return "music.note"
        case .logout: return "rectangle.portrait.and.arrow.right"
        }
    }
}
