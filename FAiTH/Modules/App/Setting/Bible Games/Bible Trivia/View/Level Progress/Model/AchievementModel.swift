//
//  AchievementModel.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/19/25.
//

import Foundation

struct AchievementModel: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
}

enum LeaderboardTier: String, CaseIterable, Identifiable {
    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case expert = "Expert"
    
    var id: String { rawValue }
}

struct LeaderboardEntry: Identifiable {
    let id = UUID()
    let rank: Int
    let player: String
    let time: String
    let score: String
    let date: String
    let isTop: Bool
}
