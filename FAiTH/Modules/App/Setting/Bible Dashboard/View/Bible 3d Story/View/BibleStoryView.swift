//
//  BibleStoryView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/4/25.
//

import SwiftUI

struct BibleStoryView: View {
    
    @State private var selectedTab: TestamentTab = .old
    
    private let sampleStories: [BibleStory] = [
        .init(imageName: "story_genesis_1",
              reference: "Genesis 1:1–5",
              chapterLabel: "CHAPTER 1",
              title: "In The Beginning",
              scenesCount: 7),
        .init(imageName: "story_genesis_2",
              reference: "Genesis 2:8–17",
              chapterLabel: "CHAPTER 2",
              title: "The Garden of Eden",
              scenesCount: 6),
        // add more…
    ]
    
    var body: some View {
        VStack(spacing: 16) {
            BibleStoriesHeaderView()
            
            TestamentSegmentedControl(selected: $selectedTab)
                .padding(.horizontal, 16)
            
            BibleStoriesGridView(stories: sampleStories)
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
    }
}

struct BibleStoriesHeaderView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var searchText: String = ""

    var body: some View {
        VStack(spacing: 16) {
            // HERO BANNER
            ZStack(alignment: .bottomLeading) {
                // Background image
                Image("3d-1") // add this asset
                    .resizable()
                    .scaledToFill()
                    .frame(height: 220)
                    .clipped()

                // Gradient overlay for text readability
                LinearGradient (
                    colors: [
                        Color.black.opacity(0.1),
                        Color.black.opacity(0.65)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 220)

                VStack(alignment: .center, spacing: 8) {
                    // Title with colored "3D"
                    HStack(spacing: 0) {
                        IBLabel(
                            text: "3D",
                            font: .semibold(.largeHeadLine),
                            color: .blue
                        )
                        IBLabel (
                            text: " Bible Stories",
                            font: .semibold(.largeHeadLine),
                            color: .white
                        )
                    }

                    IBLabel(
                        text: "Illustrated Adventures Through Scripture",
                        font: .regular(.description),
                        color: .white.opacity(0.9)
                    )
                }
                .frame(maxWidth: .infinity)
                .padding(.bottom, 32)
            }
            .frame(maxWidth: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 0))

            // SEARCH + HOME
            HStack(spacing: 10) {
                // Search bar
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))

                    TextField("Search stories...", text: $searchText)
                        .font(.system(size: 14))
                        .foregroundColor(.font)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background (
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.secondaryBg)
                )
                .overlay (
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.border, lineWidth: 1)
                )

                // Home button
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "house")
                            .font(.system(size: 12))
                            .foregroundColor(.primary)
                        IBLabel(
                            text: "Home",
                            font: .regular(.note)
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
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 16)
        .background(Color.bg.ignoresSafeArea())
    }
}

struct TestamentSegmentedControl: View {
    @Binding var selected: TestamentTab

    var body: some View {
        HStack(spacing: 0) {
            segmentButton(.old)
            segmentButton(.new)
        }
        .padding(4)
        .background (
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.bg)
        )
    }

    @ViewBuilder
    private func segmentButton(_ tab: TestamentTab) -> some View {
        let isSelected = selected == tab

        Button {
            selected = tab
        } label: {
            IBLabel(
                text: tab.rawValue,
                font: .regular(.note),
                color: isSelected ? .blue : .font
            )
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background (
                RoundedRectangle(cornerRadius: 4)
                    .fill(isSelected ? Color.secondaryBg : Color.clear)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(isSelected ? Color.border : Color.clear, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

struct BibleStoriesGridView: View {
    let stories: [BibleStory]

    // 2–3 per row depending on width
    private let columns = [
        GridItem(.adaptive(minimum: 180), spacing: 16)
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(stories) { story in
                    BibleStoryCard(story: story)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
        }
        .background(Color.bg.ignoresSafeArea())
    }
}

struct BibleStoryCard: View {
    let story: BibleStory

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Dummy image background
            ZStack {
                LinearGradient (
                    colors: [.purple, .blue],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                Image("3d-2")
                    .resizable()
                    .scaledToFill()
            }
            .frame(height: 170)
            .clipped()

            // Top-right scenes badge
            VStack {
                HStack {
                    Spacer()
                    IBLabel(
                        text: "\(story.scenesCount) scenes",
                        font: .regular(.caption),
                        color: .white
                    )
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.black.opacity(0.45))
                    )
                }
                .padding(.top, 8)
                .padding(.horizontal, 8)

                Spacer()
            }

            // Bottom info
            VStack(alignment: .leading, spacing: 6) {
                IBLabel(
                    text: story.reference,
                    font: .regular(.caption),
                    color: .white
                )
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background (
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.orange.opacity(0.85))
                )

                IBLabel (
                    text: story.chapterLabel,
                    font: .regular(.caption),
                    color: .white.opacity(0.9)
                )

                IBLabel (
                    text: story.title,
                    font: .semibold(.description),
                    color: .white
                )
            }
            .padding(10)
        }
        .frame(height: 170)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.16), radius: 10, x: 0, y: 6)
    }
}

//struct BibleStoryCard: View {
//    let story: BibleStory
//
//    var body: some View {
//        ZStack(alignment: .bottomLeading) {
//            // Background image
//            Image(story.imageName)
//                .resizable()
//                .scaledToFill()
//                .frame(height: 170)
//                .clipped()
//
//            // Top gradient for “scenes” badge
//            LinearGradient(
//                colors: [Color.black.opacity(0.0), Color.black.opacity(0.7)],
//                startPoint: .center,
//                endPoint: .bottom
//            )
//
//            // Top-right “X scenes” badge
//            VStack {
//                HStack {
//                    Spacer()
//                    IBLabel(
//                        text: "\(story.scenesCount) scenes",
//                        font: .regular(.caption),
//                        color: .white
//                    )
//                    .padding(.horizontal, 8)
//                    .padding(.vertical, 4)
//                    .background(
//                        RoundedRectangle(cornerRadius: 10)
//                            .fill(Color.black.opacity(0.45))
//                    )
//                }
//                .padding(.top, 8)
//                .padding(.horizontal, 8)
//
//                Spacer()
//            }
//
//            // Bottom content
//            VStack(alignment: .leading, spacing: 6) {
//                // Reference pill
//                IBLabel(
//                    text: story.reference,
//                    font: .regular(.caption),
//                    color: .white
//                )
//                .padding(.horizontal, 8)
//                .padding(.vertical, 3)
//                .background(
//                    RoundedRectangle(cornerRadius: 6)
//                        .fill(Color.orange.opacity(0.85))
//                )
//
//                // Chapter label
//                IBLabel(
//                    text: story.chapterLabel,
//                    font: .regular(.caption),
//                    color: .white.opacity(0.9)
//                )
//
//                // Title
//                IBLabel(
//                    text: story.title,
//                    font: .semibold(.description),
//                    color: .white
//                )
//            }
//            .padding(10)
//        }
//        .frame(height: 170)
//        .clipShape(RoundedRectangle(cornerRadius: 14))
//        .shadow(color: .black.opacity(0.16), radius: 10, x: 0, y: 6)
//    }
//}

#Preview {
    BibleStoryView()
}
