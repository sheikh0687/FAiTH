//
//  BibleTriviaView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/17/25.
//

import SwiftUI

struct BibleTriviaView: View {
    
    private let stats: [StatItem] = [
        .init(title: "Level 0",
              value: "Novice",
              subtitle: nil,
              icon: "bolt.circle",
              colors: [.orange, .yellow]),
        .init(title: "Total XP",
              value: "62",
              subtitle: nil,
              icon: "star.circle",
              colors: [.blue, .cyan]),
        .init(title: "Streak",
              value: "1",
              subtitle: "days",
              icon: "flame.fill",
              colors: [.orange, .red]),
        .init(title: "Achievements",
              value: "0",
              subtitle: "unlocked",
              icon: "rosette",
              colors: [.purple, .pink]),
        .init(title: "Daily Plays",
              value: "10 / 10",
              subtitle: nil,
              icon: "gamecontroller.fill",
              colors: [.green, .green.opacity(0.8)]),
        .init(title: "Bonus Plays",
              value: "+13",
              subtitle: nil,
              icon: "sparkles",
              colors: [.purple, .pink]),
        .init(title: "Shekels",
              value: "3",
              subtitle: nil,
              icon: "circle.grid.2x2",
              colors: [.yellow, .orange]),
        .init(title: "Spin for Plays",
              value: "5 shekels",
              subtitle: nil,
              icon: "arrow.2.circlepath",
              colors: [.red, .brown])
    ]

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    @State private var selectedStat: StatItem?
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        
        ScrollView {
            VStack(spacing: 20) {
                
                header
                
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(stats) { item in
                        switch item.title {
                        case "Level 0":
                            Button {
                                selectedStat = item
                            } label: {
                                statCard(item: item)
                            }
                            .buttonStyle(.plain)
                        case "Total XP":
                            Button {
                                selectedStat = item
                            } label: {
                                statCard(item: item)
                            }
                            .buttonStyle(.plain)
                        case "Streak":
                            Button {
                                selectedStat = item
                            } label: {
                                statCard(item: item)
                            }
                            .buttonStyle(.plain)
                        case "Achievements":
                            Button {
                                selectedStat = item
                            } label: {
                                statCard(item: item)
                            }
                            .buttonStyle(.plain)
                        default:
                            statCard(item: item)
                        }
                    }
                }
                
                Button {
                    selectedStat = StatItem (
                        title: "Leaderboard",
                        value: "",
                        subtitle: nil,
                        icon: "list.number",
                        colors: [.clear, .clear]
                    )
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "list.number")
                        Text("View Leaderboard")
                    }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .background (
                        RoundedRectangle(cornerRadius: 14)
                            .fill (
                                LinearGradient (
                                    colors: [.blue, .cyan],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    )
                }
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        levelCard (
                            title: "Beginner Level",
                            subtitle: "Basic biblical knowledge for beginners!",
                            badgeText: "BEGINNER",
                            badgeColor: .white.opacity(0.9),
                            gradiant: [Color.green, Color.green.opacity(0.8)],
                            buttonTitle: "Play Game",
                            buttonIcon: "play.fill",
                            isLocked: false
                        )
                        
                        levelCard (
                            title: "Intermediate Level",
                            subtitle: "Requires Level 5 (You're Level 0)",
                            badgeText: "Lv 5 INTERMEDIATE",
                            badgeColor: .white.opacity(0.9),
                            gradiant: [Color.orange, Color.yellow],
                            buttonTitle: "Unlock (5 Shekels)",
                            buttonIcon: "lock.open.fill",
                            isLocked: true
                        )
                        
                        levelCard (
                            title: "Expert Level",
                            subtitle: "Requires Level 10 (You’re Level 0)",
                            badgeText: "Lv 10  EXPERT",
                            badgeColor: .white.opacity(0.9),
                            gradiant: [Color.red, Color.orange],
                            buttonTitle: "Unlock (5 Shekels)",
                            buttonIcon: "lock.open.fill",
                            isLocked: true
                        )
                    }
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    
                    IBLabel (
                        text: "More Bible Games",
                        font: .bold(.headLine),
                        color: .primaryFont
                    )
                    
                    VStack(spacing: 16) {
                        moreGameCard (
                            title: "Bible Blast",
                            description: "Match biblical symbols like doves, loaves, fish, and scrolls through Scripture’s greatest stories!",
                            icon: "sparkles",
                            gradiant: [Color.cyan, Color.blue],
                            isNew: true,
                            buttonTitle: "Play Bible Blast"
                        )
                        
                        moreGameCard (
                            title: "Bible Blocks",
                            description: "Stack biblical blocks with the strength of Samson in this Tetris‑style puzzle adventure!",
                            icon: "square.grid.2x2",
                            gradiant: [Color.purple, Color.orange],
                            isNew: true,
                            buttonTitle: "Play bible Block"
                        )
                    }
                }
            }
            .padding(.horizontal, 16)
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .sheet(item: $selectedStat) { stat in
            if stat.title == "Level 0" {
                LevelProgressView (
                    level: 0,
                    rankTitle: "Novice",
                    currentXP: 72,
                    targetXP: 100
                )
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
            } else if stat.title == "Total XP" {
                LevelProgressView (
                    level: 72,
                    rankTitle: "Total XP Earned"
                )
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
            } else if stat.title == "Streak" {
                LevelProgressView (
                    level: 1,
                    rankTitle: "Day Streak"
                )
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
            } else if stat.title == "Achievements" {
                LevelProgressView (
                    rankTitle: "Achievements"
                )
                    .presentationDetents([.medium])
                    .presentationDragIndicator(.visible)
            } else if stat.title == "Leaderboard" {
                LevelProgressView (
                    rankTitle: "Leaderboard"
                )
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
            }
        }
    }
    
    private var header: some View {
        VStack {
            ZStack(alignment: .bottom) {
                Image("3d-1")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 220)
                    .clipped()
                
                LinearGradient (
                    colors: [
                        Color.clear,
                        Color.purple.opacity(0.6),
                        Color.purple.opacity(0.9)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 220)
                
                VStack(spacing: 8) {
                    HStack(spacing: 8) {
                        Image(systemName: "gamecontroller.fill")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundColor(.yellow)
                        
                        IBLabel (
                            text: "Bible Trivia",
                            font: .bold(.largeTitle),
                            color: .white
                        )
                    }
                    
                    IBLabel (
                        text: "Test your biblical knowledge and have fun!",
                        font: .regular(.description),
                        color: .white.opacity(0.9)
                    )
                }
                .multilineTextAlignment(.center)
                .padding(.bottom, 32)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 220)
            
            HStack {
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "house")
                            .font(.system(size: 12))
                            .foregroundColor(.purple)
                        IBLabel (
                            text: "Back to home",
                            font: .regular(.description),
                            color: .purple
                        )
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background (
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.secondaryBg)
                    )
                    .overlay (
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.border, lineWidth: 1)
                    )

                    Spacer()
                    
                    Button {
                        print("Sound")
                    } label: {
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 12, weight: .medium))
                            .foregroundColor(.white)
                            .frame(width: 24, height: 24)
                            .background (
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(Color.green)
                            )
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                }
            }
        }
    }
    
    private func statCard(item: StatItem) -> some View {
        
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                Image(systemName: item.icon)
                    .font(.system(size: 12, weight: .semibold))
                IBLabel(
                    text: item.title,
                    font: .semibold(.caption),
                    color: .white.opacity(0.9)
                )
            }
            .foregroundColor(.white.opacity(0.9))
            
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(item.value)
                    .font(.system(size: 14, weight: .bold))

                if let subtitle = item.subtitle {
                    Text(subtitle)
                        .font(.system(size: 10, weight: .semibold))
                }
            }
            .foregroundColor(.white)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, minHeight: 54, alignment: .leading)
        .background (
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill (
                    LinearGradient (
                        colors: item.colors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }
    
    private func levelCard (
        title: String,
        subtitle: String,
        badgeText: String,
        badgeColor: Color,
        gradiant: [Color],
        buttonTitle: String,
        buttonIcon: String,
        isLocked: Bool
    ) -> some View {
        
        VStack(alignment: .leading, spacing: 12) {
            
            HStack {
                Image(systemName: isLocked ? "trophy" : "star.circle")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.white.opacity(0.9))
                
                Spacer()
                
                IBLabel (
                    text: badgeText,
                    font: .semibold(.note),
                    color: .black.opacity(0.8)
                )
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background (
                    Capsule()
                        .fill(badgeColor)
                        .opacity(0.95)
                )
            }
            
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.15))
                .frame(width: 90, height: 90)
                .overlay (
                    Image(systemName: isLocked ? "lock.fill" : "figure.walk")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(.white)
                )
                .frame(maxWidth: .infinity, alignment: .center)
            
            VStack(alignment: .leading, spacing: 4) {
                IBLabel (
                    text: title,
                    font: .bold(.title),
                    color: .white
                )
                
                IBLabel (
                    text: subtitle,
                    font: .regular(.description),
                    color: .white.opacity(0.9)
                )
                .fixedSize(horizontal: false, vertical: true)
            }
            
            NavigationLink {
                TriviaLevelView()
            } label: {
                HStack {
                    Image(systemName: buttonIcon)
                    Text(buttonTitle)
                }
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(isLocked ? Color.red : Color.green)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background (
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.white.opacity(0.9))
                )
            }
        }
        .padding(16)
        .frame(width: 260)
        .background (
            RoundedRectangle(cornerRadius: 24)
                .fill (
                    LinearGradient (
                        colors: gradiant,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }
    
    private func moreGameCard(
        title: String,
        description: String,
        icon: String,
        gradiant: [Color],
        isNew: Bool,
        buttonTitle: String
    ) -> some View {
        
        VStack(alignment: .leading, spacing: 12) {
            
            HStack {
                    
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.18))
                        .frame(width: 40, height: 40)
                    Image(systemName: icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                Spacer()
                
                if isNew {
                    IBLabel (
                        text: "New!",
                        font: .semibold(.note),
                        color: .white
                    )
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background (
                        Capsule()
                            .fill(Color.orange)
                    )
                }
            }
                        
            VStack(alignment: .leading, spacing: 4) {
                IBLabel (
                    text: title,
                    font: .bold(.title),
                    color: .white
                )
                
                IBLabel (
                    text: description,
                    font: .regular(.description),
                    color: .white.opacity(0.9)
                )
                .fixedSize(horizontal: false, vertical: true)
            }
            
            Button {
                
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: icon)
                    Text(buttonTitle)
                }
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(Color.blue)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white)
                )
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(
                    LinearGradient(
                        colors: gradiant,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }

}

#Preview {
    BibleTriviaView()
}
