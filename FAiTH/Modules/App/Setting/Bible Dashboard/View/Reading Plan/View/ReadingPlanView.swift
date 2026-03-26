//
//  ReadingPlanView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/4/25.
//

import SwiftUI

struct ReadingPlanView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var showPlanSheet = false
    
    var body: some View {
        VStack(spacing: 16) {

            // MARK: Hero Card
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.secondaryBg)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.border, lineWidth: 1)
                    )

                VStack(spacing: 18) {

                    // Center circular icon
                    ZStack {
                        Circle()
                            .fill(Color.blue.opacity(0.08))
                            .frame(width: 70, height: 70)

                        Image(systemName: "target")
                            .font(.system(size: 28, weight: .regular))
                            .foregroundColor(.blue)
                    }

                    // Title
                    IBLabel(
                        text: "Start Your Bible Reading Journey",
                        font: .semibold(.subtitle)
                    )

                    // Subtitle
                    IBLabel(
                        text: "Create a personalized reading plan to help you stay consistent and track your progress through Scripture.",
                        font: .regular(.description),
                        color: .font
                    )
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)

                    // CTA button
                    Button {
                        // create reading plan action
                        showPlanSheet = true
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "plus")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.white)
                            IBLabel(
                                text: "Create Reading Plan",
                                font: .semibold(.description),
                                color: .white
                            )
                        }
                        .padding(.horizontal, 26)
                        .padding(.vertical, 10)
                        .background (
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.blue)
                        )
                    }
                    .buttonStyle(.plain)
                    .padding(.top, 4)
                }
                .padding(.vertical, 32)
            }
            .frame(maxWidth: .infinity)

            // MARK: Preset Plans Row
            HStack(spacing: 12) {
                ReadingPresetCard(
                    title: "Read the Whole Bible",
                    subtitle: "All 66 books, 1189 chapters"
                )

                ReadingPresetCard(
                    title: "New Testament in 90 Days",
                    subtitle: "27 books, 260 chapters"
                )

                ReadingPresetCard(
                    title: "Old Testament in 1 Year",
                    subtitle: "39 books, 929 chapters"
                )
            }

            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .background(Color.bg.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle("Reading Plan")
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button { dismiss() } label: {
                    IBBackButton()
                }
            }
        }
        .sheet(isPresented: $showPlanSheet) {
            SchedulePlanView()
        }
    }
}

struct ReadingPresetCard: View {
    let title: String
    let subtitle: String

    var body: some View {
        VStack(alignment: .center, spacing: 8) {
            Image(systemName: "book")
                .font(.system(size: 14))
                .foregroundColor(.primary)
            
            IBLabel(
                text: title,
                font: .semibold(.note)
            )
            .multilineTextAlignment(.center)

            IBLabel(
                text: subtitle,
                font: .regular(.caption),
                color: .font
            )
            .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, alignment: .center)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.secondaryBg)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.border, lineWidth: 1)
        )
    }
}

#Preview {
    ReadingPlanView()
}
