//
//  TheologySclResultView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/30/25.
//

import SwiftUI

struct TheologySclResultView: View {
    
    private let cards: [ProgressCardModel] = [
        .init(title: "Overall Progress",
              valueText: "0",
              subtitle: "0 of 632 lessons",
              systemIcon: "chart.line.uptrend.xyaxis",
              showBar: true,
              progress: 0),
        .init(title: "Courses Completed",
              valueText: "0",
              subtitle: "of 120 courses",
              systemIcon: "graduationcap",
              showBar: false,
              progress: 0),
        .init(title: "Lesson Quizzes",
              valueText: "0",
              subtitle: "passed at 80%+",
              systemIcon: "rectangle.on.rectangle",
              showBar: false,
              progress: 0),
        .init(title: "Exams Passed",
              valueText: "0",
              subtitle: "at 80%+",
              systemIcon: "circle",
              showBar: false,
              progress: 0)
    ]
    
    private let tiers: [CertTier] = [
        .init(name: "Bronze",   percentText: "25% courses",  color: .orange, icon: "medal"),
        .init(name: "Silver",   percentText: "50% courses",  color: .gray,   icon: "medal.fill"),
        .init(name: "Gold",     percentText: "75% courses",  color: .yellow, icon: "trophy.fill"),
        .init(name: "Platinum", percentText: "100% courses", color: .purple, icon: "crown.fill")
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 4) {
                        IBLabel(text: "Theology Bible School - Results", font: .bold(.title))
                        
                        IBLabel(text: "Track your progress across all 120 courses.", font: .semibold(.description), color: .font)
                    }
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(cards) { card in
                                ProgressCardView(model: card)
                                    .frame(width: 180, height: 130)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                    
                    CertificateStatsView(tiers: tiers)
                    
                    // Your Certificates empty state
                    CertificatesEmptyView()
                }
                .padding(.top, 8)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 24)
        .background(Color.bg)
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                IBBackButton()
            }
        }
    }
}

struct ProgressCardView: View {
    
    let model: ProgressCardModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                IBLabel(text: model.title, font: .medium(.description))
                Spacer()
                Image(systemName: model.systemIcon)
                    .font(.system(size: 12, weight: .semibold))
            }
            
            IBLabel(text: model.valueText, font: .bold(.headLine))
            
            if model.showBar {
                ProgressView(value: model.progress)
                    .progressViewStyle(.linear)
                IBLabel(text: model.subtitle, font: .regular(.caption), color: .font)
            } else {
                IBLabel(text: model.subtitle, font: .regular(.caption), color: .font)
            }
        }
        .padding(14)
        .background (
            RoundedRectangle(cornerRadius: 10).fill(Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.border, lineWidth:  1)
        )
    }
}

struct CertificateStatsView: View {
    
    let tiers: [CertTier]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            headerSection
            tiersRow
            footerSection
        }
        .padding(16)
        .background (
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.secondaryBg)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.border, lineWidth: 1)
        )
    }
    
    // MARK: - Pieces split out (no new struct)
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 8) {
                Image(systemName: "person.3")
                    .foregroundColor(.primary)
                IBLabel(text: "Certificate Achievement Statistics",
                        font: .semibold(.title))
            }
            IBLabel(text: "See how students worldwide are progressing through the Theology Bible School",
                    font: .regular(.description),
                    color: .font)
        }
    }
    
    private var tiersRow: some View {
        
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 24) {
                ForEach(tiers) { tier in
                    tierColumn(for: tier)
                }
            }
        }
    }
    
    @ViewBuilder
    private func tierColumn(for tier: CertTier) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                Image(systemName: tier.icon)
                    .foregroundColor(tier.color)
                IBLabel(text: tier.name, font: .semibold(.note))
            }
            IBLabel(text: tier.percentText, font: .regular(.caption), color: .font)
            IBLabel(text: "Student", font: .regular(.caption), color: .font)
            
            ProgressView(value: 0)
                .progressViewStyle(.linear)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var footerSection: some View {
        VStack {
            Divider()
                .padding(.top, 4)
            IBLabel(text: "Total students with certificates:",
                    font: .semibold(.description),
                    color: .font)
                .frame(maxWidth: .infinity, alignment: .center)
        }
    }
}

struct CertificatesEmptyView: View {
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Section title
            HStack(spacing: 6) {
                Image(systemName: "rosette")
                    .foregroundColor(.primary)
                IBLabel(text: "Your Certificates",
                        font: .semibold(.title))
            }

            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.secondaryBg)
                    .overlay (
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.border, lineWidth: 1)
                    )

                VStack(spacing: 16) {
                    Image(systemName: "rosette")
                        .font(.system(size: 40, weight: .regular))
                        .foregroundColor(.black.opacity(0.7))

                    IBLabel(text: "Start Your Certificate Journey",
                            font: .semibold(.headLine))

                    IBLabel(
                        text: "Complete courses to earn certificates and showcase your theological knowledge!",
                        font: .regular(.description),
                        color: .font
                    )
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: 360)

                    VStack(alignment: .leading, spacing: 6) {
                        certificateRow(
                            icon: "medal",
                            color: .orange,
                            title: "Bronze Certificate",
                            detail: "Complete 25% of courses (30 courses)"
                        )
                        certificateRow(
                            icon: "medal.fill",
                            color: .gray,
                            title: "Silver Certificate",
                            detail: "Complete 50% of courses (60 courses)"
                        )
                        certificateRow(
                            icon: "trophy.fill",
                            color: .yellow,
                            title: "Gold Certificate",
                            detail: "Complete 75% of courses (90 courses)"
                        )
                        certificateRow(
                            icon: "crown.fill",
                            color: .purple,
                            title: "Platinum Certificate",
                            detail: "Complete 100% of courses (120 courses)"
                        )
                    }
                }
                .padding(.vertical, 32)
                .padding(.horizontal, 24)
            }
        }
    }

    private func certificateRow(
        icon: String,
        color: Color,
        title: String,
        detail: String
    ) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(color)

            VStack(alignment: .leading, spacing: 0) {
                IBLabel(
                    text: "\(title):",
                    font: .semibold(.note)
                )
                IBLabel(
                    text: detail,
                    font: .regular(.caption),
                    color: .font
                )
            }
        }
    }
}

#Preview {
    TheologySclResultView()
}
