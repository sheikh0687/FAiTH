//
//  TermsCondition.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import SwiftUI

struct TermsConditionView: View {
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                VStack(alignment: .center, spacing: 4) {
                    ZStack {
                        Circle()
                            .fill(.secondaryBg)      // light blue background
                            .frame(width: 44, height: 44)        // tweak to match size
                        
                        Image(systemName: "shield")             // or "shield.fill" if you want filled
                            .font(.system(size: 20, weight: .regular))
                            .foregroundColor(Color.blue)
                    }
                    
                    IBLabel(text: "Why Choose Faith Ai?", font: .bold(.title))
                    
                    IBLabel(text: "Preserving biblical truth in an age of theological manipulation and digital uncertainty.", font: .semibold(.description), color: .font)
                }
                
                MissionCardView()
                
                VStack(alignment: .leading,spacing: 8) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle")
                            .foregroundColor(.red)
                            .fontWeight(.semibold)
                        
                        IBLabel(text: "Why Mainstream AI Platforms Are Compromised", font: .semibold(.title))
                    }
                    
                    IBLabel(text: "The following concerns reflect the assessment of Faith Ai's leadership based on documented developments and observed patterns in mainstream AI and digital content platforms.", font: .regular(.footNote), color: .font)
                }
                
                WarningSectionView()
                
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 24)
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                IBBackButton()
            }
        }
        .background(Color.bg.ignoresSafeArea())
    }
}

struct MissionCardView: View {
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            
            // Left icon
            ZStack {
                Circle()
                    .fill(Color.blue.opacity(0.08))
                    .frame(width: 32, height: 32)
                
                Image(.bookOffline)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.blue)
            }
            .padding(.top, 4)
            
            // Texts
            VStack(alignment: .leading, spacing: 6) {
                IBLabel(text: "Our Mission", font: .semibold(.title))
                                
                IBLabel(text: """
Faith Ai exists to protect and preserve the sacred Word of God, its teachings, and sound biblical interpretations. We provide biblically accurate, theologically sound answers grounded in Scripture and vetted by conservative theologians.
""", font: .regular(.description), color: .font)
            }
        }
        .padding()
        .background (
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.blue.opacity(0.06))
        )
        .overlay (
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.blue.opacity(0.15), lineWidth: 1)
        )
        .padding(.horizontal)
    }
}

struct WarningSectionView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack(spacing: 8) {
                Image(systemName: "exclamationmark.circle")
                    .foregroundColor(.red)
                IBLabel(text: "Theological Control & Content Manipulation", font: .semibold(.title))
            }
            .padding(.top, 8)

            // Blocks – replace text with your IBLabel if you like
            VStack(alignment: .leading, spacing: 8) {
                IBLabel(text: "ChatGPT/Israel Partnership Concerns", font: .semibold(.subtitle))
                IBLabel(text: "Recent agreements between ChatGPT and international entities raise serious concerns about who controls Christian and theological content...", font: .regular(.description))
            }

            VStack(alignment: .leading, spacing: 8) {
                IBLabel(text: "Corporate Ownership & Bias", font: .semibold(.subtitle))
                
                IBLabel(text: "ChatGPT is owned and operated by OpenAI, whose leadership has publicly aligned with progressive positions that often contradict biblical teaching...", font: .regular(.description))
            }

            VStack(alignment: .leading, spacing: 8) {
                IBLabel(text: "Mainstream Media as Primary Source", font: .semibold(.subtitle))

                IBLabel(text: "ChatGPT and similar platforms rely heavily on mainstream media and popular internet sources for their training data...", font: .regular(.description))
            }

            VStack(alignment: .leading, spacing: 8) {
                IBLabel(text: "The Path to Perversion of Scripture", font: .semibold(.subtitle))

                IBLabel(text: "This is how subtle perversion of God’s Word begins—not with outright denial, but with gradual compromise...", font: .regular(.description))
            }
        }
        .padding(16)
        .background (
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.red.opacity(0.03))
        )
        .overlay (
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.red.opacity(0.15), lineWidth: 1)
        )
        .padding(.horizontal)
    }
}

#Preview {
    TermsConditionView()
}
