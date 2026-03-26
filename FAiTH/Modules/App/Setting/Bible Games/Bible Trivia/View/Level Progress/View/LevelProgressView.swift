//
//  StatDetailView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/18/25.
//

import SwiftUI

struct LevelProgressView: View {
    
    var level: Int = 0
    var rankTitle: String = "Leaderboard"
    var currentXP: Int = 72
    var targetXP: Int = 100
    
    @Environment(\.dismiss) var dismiss
    @State private var selectedTier: LeaderboardTier = .beginner
    
    private let achievements: [AchievementModel] = [
        .init(title: "Perfect Score", subtitle: "Get 100% on any quiz", icon: "rosette"),
        .init(title: "Marathon Runner", subtitle: "Complete 10 quizzes in one session", icon: "gamecontroller.fill"),
        .init(title: "Streak Master", subtitle: "Achieve a 7-day streak", icon: "flame"),
        .init(title: "Scholar", subtitle: "Reach level 10", icon: "star"),
        .init(title: "Swift Servant", subtitle: "Answer 5 questions correctly under 10 seconds each", icon: "bolt.fill")
    ]
    private var entries: [LeaderboardEntry] {
        [
        LeaderboardEntry(rank: 1, player: "Veto", time: "0:24", score: "10/10", date: "11/27/25", isTop: true),
        LeaderboardEntry(rank: 2, player: "TestPlayer123", time: "2:31", score: "10/10", date: "11/25/25", isTop: false)
        ]
    }
    
    var body: some View {
        
        if rankTitle == "Novice" {
            VStack(spacing: 16) {
                
                // Header
                HStack(spacing: 8) {
                    Image(systemName: "bolt")
                        .foregroundColor(.yellow)
                    IBLabel (
                        text: "Level Progress",
                        font: .semibold(.largeTitle),
                        color: .primaryFont
                    )
                    
                    Spacer()
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.primary)
                    }
                }
                
                IBLabel(
                    text: "Your current rank and progression details",
                    font: .regular(.description),
                    color: .font
                )
                .frame(maxWidth: .infinity, alignment: .leading)
                
                VStack(spacing: 4) {
                    IBLabel(
                        text: "\(level)",
                        font: .bold(.heavyLarge),
                        color: .yellow
                    )
                    IBLabel(
                        text: rankTitle,
                        font: .semibold(.largeTitle),
                        color: .primaryFont
                    )
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top, 8)
                
                VStack(spacing: 4) {
                    HStack {
                        IBLabel (
                            text: "Progress to Level \(level + 1)",
                            font: .regular(.description),
                            color: .font
                        )
                        Spacer()
                        IBLabel (
                            text: "\(currentXP)/\(targetXP) XP",
                            font: .medium(.description),
                            color: .font
                        )
                    }
                    
                    ProgressView(value: Double(currentXP), total: Double(targetXP))
                        .tint(.colorButton)
                        .frame(height: 6)
                        .padding(.top, 4)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    IBLabel(
                        text: "Rank Titles",
                        font: .semibold(.description),
                        color: .primaryFont
                    )
                    
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 4) {
                            IBLabel(text: "◦ Lv.1–5: Disciple", font: .semibold(.note), color: .font)
                            IBLabel(text: "◦ Lv.11–15: Teacher", font: .semibold(.note), color: .font)
                            IBLabel(text: "◦ Lv.21+: Theologian", font: .semibold(.note), color: .font)
                        }
                        Spacer()
                        VStack(alignment: .leading, spacing: 4) {
                            IBLabel(text: "◦ Lv.6–10: Scholar", font: .semibold(.note), color: .font)
                            IBLabel(text: "◦ Lv.16–20: Elder", font: .semibold(.note), color: .font)
                        }
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.bg)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.border, lineWidth: 1)
                )
                
                HStack {
                    Spacer()
                    Button {
                        dismiss()
                    } label: {
                        IBLabel(
                            text: "Close",
                            font: .semibold(.description),
                            color: .white
                        )
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.colorButton)
                        )
                    }
                }
                .padding(.top)
            }
            .padding(16)
        }
        
        if rankTitle == "Total XP Earned" {
            VStack(spacing: 16) {
                
                // Header
                HStack(spacing: 8) {
                    Image(systemName: "star")
                        .foregroundColor(.accentColor)
                    IBLabel (
                        text: "Experience Points",
                        font: .semibold(.largeTitle),
                        color: .primaryFont
                    )
                    
                    Spacer()
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.primary)
                    }
                }
                
                IBLabel (
                    text: "How you earn XP in Bible Games",
                    font: .regular(.description),
                    color: .font
                )
                .frame(maxWidth: .infinity, alignment: .leading)
                
                VStack(spacing: 4) {
                    IBLabel (
                        text: "\(level)",
                        font: .bold(.heavyLarge),
                        color: .accentColor
                    )
                    IBLabel (
                        text: rankTitle,
                        font: .semibold(.largeTitle),
                        color: .primaryFont
                    )
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top, 8)
                
                VStack(alignment: .leading, spacing: 8) {
                    IBLabel(
                        text: "How to Earn XP",
                        font: .semibold(.description),
                        color: .primaryFont
                    )
                    
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            IBLabel(text: "Correct Answer", font: .semibold(.note), color: .primaryFont)
                            Spacer()
                            IBLabel(text: "+10 XP", font: .bold(.caption), color: .green)
                        }
                        HStack {
                            IBLabel(text: "Wrong Answer", font: .semibold(.note), color: .primaryFont)
                            Spacer()
                            IBLabel(text: "+2 XP", font: .bold(.caption), color: .yellow)
                        }
                        HStack {
                            IBLabel(text: "Daily Bonus (First Play)", font: .semibold(.note), color: .primaryFont)
                            Spacer()
                            IBLabel(text: "+50 XP", font: .bold(.caption), color: .blue)
                        }
                        HStack {
                            IBLabel(text: "Perfect Score Bonus", font: .semibold(.note), color: .primaryFont)
                            Spacer()
                            IBLabel(text: "+100 XP", font: .bold(.caption), color: .orange)
                        }
                    }
                }
                .padding()
                .background (
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.bg)
                )
                .overlay (
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.border, lineWidth: 1)
                )
                
                IBLabel (
                    text: "Level = √(XP ÷ 100)",
                    font: .regular(.caption),
                    color: .font
                )
                
                HStack {
                    Spacer()
                    Button {
                        dismiss()
                    } label: {
                        IBLabel (
                            text: "Close",
                            font: .semibold(.description),
                            color: .white
                        )
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)
                        .background (
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.colorButton)
                        )
                    }
                }
                //            .padding(.top)
            }
            .padding(16)
        }
        
        if rankTitle == "Day Streak" {
            VStack(spacing: 16) {
                
                // Header
                HStack(spacing: 8) {
                    Image(systemName: "flame")
                        .foregroundColor(Color(.orange))
                    IBLabel (
                        text: "Daily Streak",
                        font: .semibold(.largeTitle),
                        color: .primaryFont
                    )
                    
                    Spacer()
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.primary)
                    }
                }
                
                IBLabel (
                    text: "Keep playing daily to build your streak!",
                    font: .regular(.description),
                    color: .font
                )
                .frame(maxWidth: .infinity, alignment: .leading)
                
                VStack(spacing: 4) {
                    IBLabel (
                        text: "\(level)",
                        font: .bold(.heavyLarge),
                        color: .orange
                    )
                    IBLabel (
                        text: rankTitle,
                        font: .semibold(.largeTitle),
                        color: .primaryFont
                    )
                    IBLabel (
                        text: "Last played: 12/17/2025",
                        font: .regular(.caption),
                        color: .font
                    )
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top, 8)
                
                VStack(alignment: .leading, spacing: 8) {
                    IBLabel(
                        text: "Streak Milestones",
                        font: .semibold(.description),
                        color: .primaryFont
                    )
                    
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            IBLabel(text: "◦ 7 Days", font: .semibold(.note), color: .primaryFont)
                            Spacer()
                            IBLabel(text: "Streak Master Achievement", font: .medium(.caption), color: .font)
                        }
                        HStack {
                            IBLabel(text: "◦ 30 Days", font: .semibold(.note), color: .primaryFont)
                            Spacer()
                            IBLabel(text: "Confetti Celebration", font: .medium(.caption), color: .font)
                        }
                        HStack {
                            IBLabel(text: "◦ 100 Days", font: .semibold(.note), color: .primaryFont)
                            Spacer()
                            IBLabel(text: "Epic Celebration", font: .medium(.caption), color: .font)
                        }
                    }
                }
                .padding()
                .background (
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.bg)
                )
                .overlay (
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.border, lineWidth: 1)
                )
                
                IBLabel (
                    text: "Play at least one quiz each day to maintain your streak!",
                    font: .regular(.caption),
                    color: .font
                )
                
                HStack {
                    Spacer()
                    Button {
                        dismiss()
                    } label: {
                        IBLabel (
                            text: "Close",
                            font: .semibold(.description),
                            color: .white
                        )
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)
                        .background (
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.colorButton)
                        )
                    }
                }
                //            .padding(.top)
            }
            .padding(16)
        }
        
        if rankTitle == "Achievements" {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    HStack(spacing: 8) {
                        Image(systemName: "rosette")
                            .foregroundColor(.purple)
                        IBLabel (
                            text: "Achievements",
                            font: .semibold(.largeTitle),
                            color: .primaryFont
                        )
                        
                        Spacer()
                        
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.primary)
                        }
                    }
                    
                    IBLabel (
                        text: "0 of 5 achievements unlocked",
                        font: .regular(.description),
                        color: .font
                    )
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    VStack(spacing: 10) {
                        ForEach(achievements) { achievment in
                            Achievement(achievement: achievment)
                        }
                    }

                    HStack {
                        Spacer()
                        Button {
                            dismiss()
                        } label: {
                            IBLabel (
                                text: "Close",
                                font: .semibold(.description),
                                color: .white
                            )
                            .padding(.horizontal, 20)
                            .padding(.vertical, 8)
                            .background (
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.colorButton)
                            )
                        }
                    }
                }
                .padding(16)
            }
        }
        
        if rankTitle == "Leaderboard" {
            VStack(alignment: .leading, spacing: 16) {
                // HEADER
                VStack(spacing: 8) {
                    HStack(spacing: 8) {
                        IBLabel (
                            text: "Leaderboard - \(selectedTier.rawValue)",
                            font: .semibold(.largeTitle),
                            color: .primaryFont
                        )
                        
                        Spacer()
                        
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.primary)
                        }
                    }
                    
                    IBLabel (
                        text: "Perfect scores ranked by completion time - faster wins!",
                        font: .regular(.description),
                        color: .font
                    )
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                // Tier Switcher
                HStack(spacing: 8) {
                    ForEach(LeaderboardTier.allCases) { tier in
                        Button {
                            selectedTier = tier
                        } label: {
                            HStack(spacing: 6) {
                                if tier == .beginner {
                                    Image(systemName: "star")
                                } else if tier == .intermediate {
                                    Image(systemName: "flag.2.crossed")
                                } else {
                                    Image(systemName: "trophy")
                                }
                                Text(tier.rawValue)
                            }
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundColor(selectedTier == tier ? .white : .primary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background (
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(selectedTier == tier ? Color.colorButton : Color.clear)
                            )
                            .overlay (
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(.border, lineWidth: selectedTier == tier ? 0 : 1)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                    Spacer()
                }
                
                HStack {
                    Text("#")
                        .frame(width: 24, alignment: .leading)
                    Text("Player").frame(maxWidth: .infinity, alignment: .leading)
                    Text("Time").frame(width: 60, alignment: .center)
                    Text("Score").frame(width: 60, alignment: .center)
                    Text("Date").frame(width: 90, alignment: .trailing)
                }
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.primaryFont)

                // Enteries
                VStack(spacing: 0) {
                    ForEach(entries) { entry in
                        LeaderboardRow(entry: entry)
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 10))
                
                HStack {
                    Spacer()
                    Button {
                        dismiss()
                    } label: {
                        IBLabel (
                            text: "Close",
                            font: .semibold(.description),
                            color: .white
                        )
                        .padding(.horizontal, 20)
                        .padding(.vertical, 8)
                        .background (
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.colorButton)
                        )
                    }
                }
                
                Spacer()
            }
            .padding(16)
            .padding(.horizontal, 12)
        }
    }
}

struct Achievement: View {
    let achievement: AchievementModel
    
    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(Color.bg)
                    .frame(width: 34, height: 34)
                    .overlay(
                        Circle()
                            .stroke(.border, lineWidth: 1)
                    )
                Image(systemName: achievement.icon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Color(.gray))
            }
            
            VStack(alignment: .leading,spacing: 4) {
                IBLabel(
                    text: achievement.title,
                    font: .semibold(.description),
                    color: .primaryFont
                )
                IBLabel(
                    text: achievement.subtitle,
                    font: .regular(.note),
                    color: .font
                )
            }
            
            Spacer()
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.secondaryBg)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(.border, lineWidth: 1)
        )
    }
}

struct LeaderboardRow: View {
    let entry: LeaderboardEntry
    
    var body: some View {
        HStack {
            Text("\(entry.rank)")
                .frame(width: 24, alignment: .leading)
            
            HStack(spacing: 6) {
                if entry.rank == 1 {
                    Image(systemName: "medal.fill")
                        .foregroundColor(.yellow)
                } else {
                    Image(systemName: "medal")
                        .foregroundColor(.gray)
                }
                Text(entry.player)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Text(entry.time)
                .frame(width: 60, alignment: .center)
            
            Text(entry.score)
                .frame(width: 60, alignment: .center)
            
            Text(entry.date)
                .frame(width: 90, alignment: .trailing)
        }
        .font(.system(size: 12))
        .foregroundColor(.primaryFont)
        .padding(.vertical, 8)
    }
}

//struct LevelProgressView: View {
//
//    var level: Int = 0
//    var rankTitle: String = "Novice"
//    var currentXP: Int = 72
//    var targetXP: Int = 100
//
//    @Environment(\.dismiss) var dismiss
//
//    var body: some View {
//        ZStack {
//            Color.bg.ignoresSafeArea()
//
//            VStack(spacing: 16) {
//                // Header
//                HStack(spacing: 8) {
//                    Image(systemName: "bolt.fill")
//                        .foregroundColor(.yellow)
//                    IBLabel (
//                        text: "Level Progress",
//                        font: .semibold(.largeTitle),
//                        color: .primaryFont
//                    )
//
//                    Spacer()
//
//                    Button {
//                        dismiss()
//                    } label: {
//                        Image(systemName: "xmark")
//                            .font(.system(size: 14, weight: .semibold))
//                            .foregroundColor(.primary)
//                    }
//                }
//
//                // Sub Headline
//                IBLabel (
//                    text: "Your current rank and progression details",
//                    font: .regular(.description),
//                    color: .font
//                )
//                .frame(maxWidth: .infinity, alignment: .leading)
//
//                // Level
//                VStack(spacing: 4) {
//                    IBLabel (
//                        text: "\(level)",
//                        font: .bold(.heavyLarge),
//                        color: .yellow
//                    )
//                    IBLabel (
//                        text: rankTitle,
//                        font: .semibold(.largeTitle),
//                        color: .primaryFont
//                    )
//                }
//                .frame(maxWidth: .infinity, alignment: .center)
//                .padding(.top, 8)
//
//                // Progress
//                VStack(spacing: 4) {
//                    HStack {
//                        IBLabel (
//                            text: "Progress to Level \(level + 1)",
//                            font: .regular(.description),
//                            color: .font
//                        )
//                        Spacer()
//                        IBLabel (
//                            text: "\(currentXP)\(targetXP) XP",
//                            font: .medium(.description),
//                            color: .font
//                        )
//                    }
//
//                    ProgressView(value: Double(currentXP), total: Double(targetXP))
//                        .tint(.colorButton)
//                        .frame(height: 6)
//                        .padding(.top, 4)
//                }
//
//                // Rank Description
//                VStack(alignment: .leading, spacing: 8) {
//                    IBLabel (
//                        text: "Rank Titles",
//                        font: .semibold(.description),
//                        color: .primaryFont
//                    )
//
//                    HStack(alignment: .top) {
//                        VStack(alignment: .leading,spacing: 4) {
//                            IBLabel(text: "◦ Lv.1–5: Disciple",
//                                    font: .semibold(.note),
//                                    color: .font
//                            )
//                            IBLabel(text: "◦ Lv.11–15: Teacher",
//                                    font: .semibold(.note),
//                                    color: .font
//                            )
//                            IBLabel(text: "◦ Lv.21+: Theologian",
//                                    font: .semibold(.note),
//                                    color: .font
//                            )
//                        }
//                        Spacer()
//                        VStack(alignment: .leading, spacing: 4) {
//                            IBLabel(text: "◦ Lv.6–10: Scholar",
//                                    font: .semibold(.note),
//                                    color: .font
//                            )
//                            IBLabel(text: "◦ Lv.16–20: Elder",
//                                    font: .semibold(.note),
//                                    color: .font
//                            )
//                        }
//                    }
//                }
//                .padding(.all)
//                .background (
//                    RoundedRectangle(cornerRadius: 12)
//                        .fill(Color.bg)
//                )
//                .overlay (
//                    RoundedRectangle(cornerRadius: 12)
//                        .stroke(Color.border, lineWidth: 1)
//                )
//
//                // Close Button
//                HStack {
//                    Spacer()
//                    Button {
//                        dismiss()
//                    } label: {
//                        IBLabel(
//                            text: "Close",
//                            font: .semibold(.description),
//                            color: .white
//                        )
//                        .padding(.horizontal, 20)
//                        .padding(.vertical, 8)
//                        .background (
//                            RoundedRectangle(cornerRadius: 10)
//                                .fill(Color.colorButton)
//                        )
//                    }
//                }
//                .padding(.top)
//            }
//            .padding(16)
//            .background (
//                RoundedRectangle(cornerRadius: 18)
//                    .fill(Color.secondaryBg)
//            )
//            .overlay(
//                RoundedRectangle(cornerRadius: 18)
//                    .stroke(Color.border, lineWidth: 1)
//            )
//            .padding(.horizontal, 24)
//        }
//    }
//}

#Preview {
    LevelProgressView()
}
