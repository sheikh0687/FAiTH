//
//  BibleBlastView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/21/25.
//

import SwiftUI

struct BibleBlastView: View {
    
    let currentLevel = 36
    let currentTitle = "Pilgrim"
    let currentXP = 368
    let xpToNextLevel = 10
    let xpIntoLevel = 8
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header
                levelCard
                statsGrid
                symbolGrid
                DailyChallengeBanner()
                nextLevel
            }
            .padding(.horizontal, 12)
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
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
                        text: "Match biblical symbols through Scripture's greatest stories.",
                        font: .regular(.description),
                        color: .white.opacity(0.9)
                    )
                }
                .multilineTextAlignment(.center)
                .padding(.bottom, 32)
                .frame(maxHeight: .infinity, alignment: .bottom)
                
                HStack {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.black)
                            .padding(10)
                            .background (
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(.white.opacity(0.9))
                            )
                            .frame(width: 44, height: 44)
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 12)
                .padding(.top, 8)
                .frame(maxHeight: .infinity, alignment: .top)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 220)
        }
    }
    
    private var levelCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            HStack(alignment: .center, spacing: 12) {
                
                ZStack {
                    Circle()
                        .fill(Color.purple)
                        .frame(width: 44, height: 44)
                    
                    IBLabel (
                        text: "\(currentLevel)",
                        font: .bold(.largeTitle),
                        color: .white
                    )
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        IBLabel (
                            text: "Level \(currentLevel)",
                            font: .semibold(.description),
                            color: .primaryFont
                        )
                        
                        IBLabel (
                            text: currentTitle,
                            font: .semibold(.caption),
                            color: .white
                        )
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background (
                            Capsule()
                                .fill(Color.purple)
                        )
                    }
                }

                Spacer()
                IBLabel (
                    text: "\(currentXP) XP",
                    font: .regular(.description),
                    color: .font
                )
            }
            
            ProgressView (
                value: Double(xpIntoLevel),
                total: Double(xpToNextLevel)
            )
            .tint(Color.blue)
            .frame(height: 4)
            .padding(.top, 4)
                
            HStack {
                IBLabel (
                    text: "\(xpIntoLevel) / \(xpToNextLevel) XP to next",
                    font: .regular(.note),
                    color: .font
                )
                Spacer()
                IBLabel (
                    text: "Level \(currentLevel + 1)",
                    font: .regular(.note),
                    color: .font
                )
            }
        }
        .padding(12)
        .background (
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [Color.purple.opacity(0.16),
                                 Color.blue.opacity(0.16)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .overlay (
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.white.opacity(0.4), lineWidth: 0.6)
        )
    }
    
    private var statsGrid: some View {
        VStack(spacing: 12) {
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    StatChip (
                        icon: "bolt.fill",
                        iconColor: .yellow,
                        title: "Shekels",
                        value: "6"
                    )
                    
                    StatChip (
                        icon: "speaker.wave.2.fill",
                        iconColor: .purple,
                        title: "Music",
                        value: "On"
                    )
                    
                    StatChip (
                        icon: "trophy.fill",
                        iconColor: .orange,
                        title: "Completed",
                        value: "1 / 163"
                    )
                    
                    StatChip (
                        icon: "book.closed.fill",
                        iconColor: .purple,
                        title: "Verse Journal",
                        value: "1 verses"
                    )
                }
                .padding(.vertical, 4)
            }
            
            HStack {
                Spacer()
                StatChip (
                    icon: "trophy.fill",
                    iconColor: .orange,
                    title: "Leaderboard",
                    value: "0 scores",
                    isEmphasized: true
                )
                .frame(maxWidth: 260)
                Spacer()
            }
        }
    }
    
    private var symbolGrid: some View {
        
        let symbols: [[SysbomItem]] = [
            [
                .init(title: "Cross", systemIcon: "cross", gradient: [.yellow, .orange]),
                .init(title: "Dove", systemIcon: "bird", gradient: [.blue, .teal])
            ],
            [
                .init(title: "Love", systemIcon: "heart.fill", gradient: [.pink, .red]),
                .init(title: "Olive", systemIcon: "leaf.fill", gradient: [.green, .mint])
            ],
            [
                .init(title: "Flame", systemIcon: "flame.fill", gradient: [.orange, .red]),
                .init(title: "Crown", systemIcon: "crown.fill", gradient: [.purple, .indigo])
            ],
            [
                .init(title: "Scroll", systemIcon: "doc.plaintext", gradient: [.yellow, .orange]),
                .init(title: "Fish",   systemIcon: "fish.fill",     gradient: [.teal, .blue])
            ],
            [
                .init(title: "Wheat",  systemIcon: "leaf.circle",   gradient: [.yellow, .orange]),
                .init(title: "Shield", systemIcon: "shield.fill",  gradient: [.indigo, .blue])
            ],
            [
                .init(title: "Lamp",   systemIcon: "lamp.table.fill", gradient: [.orange, .yellow]),
                .init(title: "Cloud",  systemIcon: "cloud.fill",   gradient: [.purple, .pink])
            ]
        ]
        
        return VStack(spacing: 10) {
            ForEach(0..<symbols.count, id: \.self) { row in
                HStack(spacing: 10) {
                    ForEach(symbols[row]) { item in
                        SymbolPill(item: item)
                    }
                }
            }
        }
    }
    
    private var nextLevel: some View {
        VStack(alignment: .center, spacing: 4) {
            HStack(spacing: 6) {
                Image(systemName: "gamecontroller.fill")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.orange)

                IBLabel (
                    text: "Select a Level to Play",
                    font: .bold(.largeTitle),
                    color: .orange
                )
            }
            
            HStack {
                IBLabel (
                    text: "Tap any unlocked level to start matching biblical symbols!",
                    font: .regular(.description),
                    color: .primary.opacity(0.7)
                )
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }
}

struct StatChip: View {
    let icon: String
    let iconColor: Color
    let title: String
    let value: String
    var isEmphasized: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                ZStack {
                    Circle()
                        .fill(iconColor.opacity(0.9))
                        .frame(width: 28, height: 28)
                    
                    Image(systemName: icon)
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                Spacer()
            }
            
            IBLabel (
                text: title,
                font: .regular(.caption),
                color: .black
            )
            
            IBLabel (
                text: value,
                font: isEmphasized ? .bold(.description) : .semibold(.description),
                color: .black
            )
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background (
         RoundedRectangle(cornerRadius: 14)
            .fill(Color.white)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 14)
                .stroke(.yellow.opacity(0.25), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.04), radius: 4, x: 0, y: 2)
    }
}

struct SymbolPill: View {
    let item: SysbomItem
    
    var body: some View {
        Button {
            print("Tap")
        } label: {
            HStack(spacing: 8) {
                Image(systemName: item.systemIcon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.white)
                
                IBLabel (
                    text: item.title,
                    font: .semibold(.description),
                    color: .white
                )
                
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background (
                LinearGradient (
                    colors: item.gradient,
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
        }
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.12), radius: 4, x: 0, y: 2)
    }
}

struct DailyChallengeBanner: View {
    
    var body: some View {
         HStack(spacing: 12) {
            
            HStack(spacing: 10) {
                
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white.opacity(0.18))
                        .frame(width: 32, height: 32)
                    
                    Image(systemName: "calendar")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                }
                
                 VStack(alignment: .leading, spacing: 2) {
                    IBLabel (
                        text: "Daily Challenge",
                        font: .semibold(.description),
                        color: .white
                    )
                    
                    IBLabel (
                        text: "Current Streak: 0 Days",
                        font: .regular(.note),
                        color: .white
                    )
                }
                
                 IBLabel (
                    text: "New",
                    font: .bold(.note),
                    color: .white
                )
                .padding(.horizontal, 6)
                .padding(.vertical, 3)
                .background (
                    Capsule()
                        .fill(Color.white.opacity(0.25))
                )
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 2) {
                IBLabel (
                    text: "2x",
                    font: .bold(.title),
                    color: .white
                )
                
                IBLabel (
                    text: "Bonus Points",
                    font: .regular(.caption),
                    color: .white
                )
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background (
            RoundedRectangle(cornerRadius: 18)
                .fill (
                    LinearGradient (
                        colors: [
                            Color.orange,
                            Color.red,
                            Color.purple
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
        )
        .shadow(color: Color.black.opacity(0.15), radius: 6, x: 0, y: 3)
    }
}

#Preview {
    BibleBlastView()
}
