//
//  ConceptDetailView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/1/25.
//

import SwiftUI

struct ConceptDetailView: View {

    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Simply Put banner
            HStack(alignment: .center, spacing: 10) {
                Image(systemName: "sparkles")
                    .foregroundColor(.blue)
                    .font(.system(size: 16, weight: .semibold))

                VStack(alignment: .leading, spacing: 4) {
                    IBLabel (
                        text: "Simply Put Mode",
                        font: .semibold(.description)
                    )

                    IBLabel (
                        text: "Get child-friendly Biblical wisdom using everyday language and relatable analogies. Perfect for understanding core concepts without theological jargon.",
                        font: .regular(.caption),
                        color: .font
                    )
                    .lineLimit(2)
                }

                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background (
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.secondaryBg)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
            )

            // Last question row
            HStack(alignment: .top, spacing: 12) {
                // Avatar
                VStack {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 28, height: 28)
                        .overlay(
                            Image(systemName: "person.fill")
                                .font(.system(size: 14))
                                .foregroundColor(.white)
                        )
                    IBLabel(text: "User",
                            font: .regular(.caption),
                            color: .font)
                }

                VStack(alignment: .leading, spacing: 4) {
                    IBLabel(
                        text: "What does the Bible teach about salvation by grace through faith?",
                        font: .regular(.description)
                    )
                    .multilineTextAlignment(.leading)

                    HStack(spacing: 6) {

                        IBLabel(text: "Dec 1, 2025 • 11:37 PM",
                                font: .regular(.caption),
                                color: .font)
                        Spacer()
                        IBLabel(text: "• Simply Put Search",
                                font: .regular(.caption),
                                color: .font)
                    }
                }

//                Spacer()

                HStack(spacing: 12) {
                    Button { } label: {
                        Image(systemName: "doc.on.doc")
                            .font(.system(size: 14))
                            .foregroundColor(.primary)
                    }
                    Button { } label: {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 14))
                            .foregroundColor(.primary)
                    }
                }
            }
            .padding(16)
            
            // Assistant response container
            HStack(alignment: .top, spacing: 14) {

                // Left Icon
                VStack(spacing: 6) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                        .padding(10)
                        .background(Color.blue)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    IBLabel (
                        text: "Faith Ai",
                        font: .regular(.caption),
                        color: .font
                    )
                }

                // Right Side Text Block
                VStack(alignment: .leading, spacing: 16) {
                    IBLabel (
                        text: "Scripture teaches that salvation is wholly of God’s grace and received through faith in Jesus Christ, not by human works. “By grace you have been saved through faith” emphasizes that the entire saving reality—deliverance from God’s wrath and final judgment—is God’s gift; even faith is granted by Him, so no one can boast (Eph. 2:8–10; Rom. 5:9) [1], [2]. Because fallen humans are spiritually dead and unable to please God, salvation rests on Christ’s redemptive work and his blood, not our merit (Gen. 3; Rom. 3:23; 6:23; Eph. 2:1–3) [2].",
                        font: .regular(.description)
                    )

                    IBLabel (
                        text: "Justification is God’s forensic act declaring the believer righteous by imputing Christ’s righteousness, apart from works (Rom. 3:21–26; 2 Cor. 5:21; Phil. 3:9) [4], [7]. The law cannot justify; all who rely on it are under a curse. From Abraham onward, Scripture insists that sinners are justified by faith, Jew and Gentile alike (Gal. 3:6–11) [6], [8].",
                        font: .regular(.description)
                    )
                }

                Spacer()
            }
            .padding(16) // Matches screenshot dark gray
            .cornerRadius(12)
            .background (
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.bg)
            )
            .overlay (
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
            )
            Spacer()
            BottomSearchView()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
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

#Preview {
    ConceptDetailView()
}
