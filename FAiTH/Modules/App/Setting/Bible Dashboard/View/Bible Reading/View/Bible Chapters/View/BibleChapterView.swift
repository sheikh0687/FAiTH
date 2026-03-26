//
//  BibleChapterView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/2/25.
//

import SwiftUI

struct BibleChapterView: View {
    
    let bookName: String        // e.g. "Genesis"
    let chaptersCount: Int      // e.g. 50
    let testamentLabel: String  // e.g. "Old Testament"
    
    @State private var selectedChapter: Int = 1
    
    private let columns: [GridItem] = Array (
        repeating: GridItem(.flexible(), spacing: 12),
        count: 5
    )
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            
            // Centered header
            VStack(spacing: 8) {
                IBLabel(
                    text: bookName,
                    font: .semibold(.largeHeadLine)
                )
                
                IBLabel(
                    text: "\(chaptersCount) chapters · \(testamentLabel)",
                    font: .regular(.description),
                    color: .font
                )
            }
            .frame(maxWidth: .infinity)
            
            // Chapters grid
            ScrollView(showsIndicators: false) {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(1...chaptersCount, id: \.self) { chapter in
                        NavigationLink {
                            ChapterDetailView(bookName: bookName, chapterIndex: chapter, totalChapters: chaptersCount)
                        } label: {
                            ChapterCell(number: chapter, isSelected: chapter == selectedChapter)
                        }
                        .simultaneousGesture(TapGesture().onEnded {
                            withAnimation(.easeInOut) {
                                selectedChapter = chapter
                            }
                        })
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 8)
                .padding(.bottom, 32)
            }
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .navigationTitle("\(bookName) \(selectedChapter)")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    // handle back
                    dismiss()
                } label: {
                    IBBackButton()
                }
            }
        }
    }
}

struct ChapterCell: View {
    let number: Int
    let isSelected: Bool
    
    var body: some View {
        IBLabel (
            text: "\(number)",
            font: .regular(.description),
            color: isSelected ? .white : .font
        )
        .frame(maxWidth: .infinity)
        .frame(height: 48)
        .background (
            RoundedRectangle(cornerRadius: 14)
                .fill(isSelected ? Color.colorButton : Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 14)
                .stroke(
                    isSelected ? Color.blue : Color.border.opacity(0.6),
                    lineWidth: 1
                )
        )
    }
}
