//
//  BibleFavoriteView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/4/25.
//

import SwiftUI

struct SavedVerseView: View {
    
    var savedCount: Int = 0
    
    var body: some View {
        VStack(spacing: 0) {
            SavedVersesTopBar(count: savedCount)
            
            Spacer()
            
            SavedVersesEmptyState {
                
            }
            
            Spacer()
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
    }
}

struct SavedVersesTopBar: View {
    @Environment(\.dismiss) private var dismiss
    var count: Int

    var body: some View {
        HStack(spacing: 12) {
            // Back arrow
            Button {
                dismiss()
            } label: {
                IBBackButton()
            }

            // Title with heart icon
            HStack(spacing: 6) {
                Image(systemName: "heart.fill")
                    .foregroundColor(.blue)
                    .font(.system(size: 14))

                IBLabel(
                    text: "Saved Verses",
                    font: .semibold(.subtitle)
                )
            }

            Spacer()

            // Right pill “0 verses”
            IBLabel (
                text: "\(count) verses",
                font: .regular(.caption)
            )
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background (
                Capsule()
                    .fill(Color.gray.opacity(0.12))
            )
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(Color.secondaryBg)                // <- white background
    }
}

struct SavedVersesEmptyState: View {
    var openBibleReader: () -> Void

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.secondaryBg)
                .overlay (
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.border, lineWidth: 1)
                )

            VStack(spacing: 16) {

                // Icon circle
                ZStack {
                    Circle()
                        .fill(Color.gray.opacity(0.12))
                        .frame(width: 56, height: 56)

                    Image("bookOffline")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 30)
                        .foregroundColor(.gray)
                }

                // Title
                IBLabel(
                    text: "No saved verses yet",
                    font: .semibold(.subtitle)
                )

                // Subtitle
                IBLabel(
                    text: "Start saving verses from the Bible reader to build your collection",
                    font: .regular(.description),
                    color: .font
                )
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

                // Button
                Button(action: openBibleReader) {
                    HStack(spacing: 8) {
                        Image("bookOffline")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18)
                            .foregroundColor(.white)
                        IBLabel(
                            text: "Open Bible Reader",
                            font: .semibold(.description),
                            color: .white
                        )
                    }
                    .padding(.horizontal, 22)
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
        .padding(.horizontal, 16)
    }
}

#Preview {
    SavedVerseView()
}
