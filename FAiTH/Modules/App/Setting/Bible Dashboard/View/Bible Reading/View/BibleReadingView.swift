//
//  BibleReadingView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/2/25.
//

import SwiftUI

struct BibleReadingView: View {
    
    @State private var searchText: String = ""
    
    // Dummy book data – replace with real model
    struct BibleBook: Identifiable {
        let id = UUID()
        let short: String
        let chapters: String
    }
    
    private let oldTestament: [BibleBook] = [
        .init(short: "Gen",  chapters: "50 ch"),
        .init(short: "Exod", chapters: "40 ch"),
        .init(short: "Lev",  chapters: "27 ch"),
        .init(short: "Num",  chapters: "36 ch"),
        .init(short: "Deut", chapters: "34 ch"),
        .init(short: "Gen",  chapters: "50 ch"),
        .init(short: "Exod", chapters: "40 ch"),
        .init(short: "Lev",  chapters: "27 ch"),
        .init(short: "Num",  chapters: "36 ch"),
        .init(short: "Deut", chapters: "34 ch"),
        .init(short: "Gen",  chapters: "50 ch"),
        .init(short: "Exod", chapters: "40 ch"),
        .init(short: "Lev",  chapters: "27 ch"),
        .init(short: "Num",  chapters: "36 ch"),
        .init(short: "Deut", chapters: "34 ch"),
        // add the rest...
    ]
    
    private let threeColumns: [GridItem] = Array(
        repeating: GridItem(.flexible(), spacing: 12),
        count: 3
    )
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            VStack(alignment: .leading,spacing: 16) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {
                        
                        // MARK: TOP HEADER
                        HStack(spacing: 12) {
                            HStack(spacing: 6) {
                                Image("bookOffline")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 16, height: 16)
                                    .foregroundColor(.primary)
                                
                                IBLabel(
                                    text: "Bible",
                                    font: .regular(.description)
                                )
                            }
                            
                            Spacer()
                            
                            HStack(spacing: 4) {
                                IBLabel(
                                    text: "ESV",
                                    font: .regular(.caption)
                                )
                                Image(systemName: "chevron.down")
                                    .font(.system(size: 10, weight: .semibold))
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Capsule().fill(Color.secondaryBg))
                            .overlay(Capsule().stroke(Color.border, lineWidth: 1))
                            
                            HStack(spacing: 4) {
                                Image(systemName: "bookmark")
                                    .font(.system(size: 12))
                                    .foregroundColor(.gray)
                                IBLabel(
                                    text: "0",
                                    font: .regular(.caption)
                                )
                                Image(systemName: "chevron.down")
                                    .font(.system(size: 10, weight: .semibold))
                                    .foregroundColor(.gray)
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Capsule().fill(Color.secondaryBg))
                            .overlay(Capsule().stroke(Color.border, lineWidth: 1))
                            
                            Button(action: {}) {
                                Image(systemName: "scope")
                                    .font(.system(size: 14))
                                    .foregroundColor(.primary)
                                    .padding(8)
                                    .background(Capsule().fill(Color.secondaryBg))
                                    .overlay(Capsule().stroke(Color.border, lineWidth: 1))
                            }
                        }
                        .padding(.horizontal, 8)
                        .padding(.vertical, 8)
                        .background (
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.secondaryBg)
                        )
                        .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 3)
                        
                        // MARK: Centered header + search
                        VStack(spacing: 16) {
                            IBLabel(
                                text: "Holy Bible",
                                font: .semibold(.largeHeadLine)
                            )
                            
                            IBLabel(
                                text: "English Standard Version (Study Bible)",
                                font: .regular(.description),
                                color: .font
                            )
                            
                            HStack(spacing: 8) {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .font(.system(size: 14))
                                
                                TextField("Search books...", text: $searchText)
                                    .font(.system(size: 14))
                                    .foregroundColor(.font)
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background (
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(Color.secondaryBg)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 18)
                                    .stroke(Color.border, lineWidth: 1)
                            )
                            .shadow(color: .black.opacity(0.03), radius: 4, x: 0, y: 2)
                            //                        .padding(.horizontal, 24)
                        }
                        .frame(maxWidth: .infinity)
                        //                    .padding(.top, 24)
                        
                        // MARK: Old Testament divider
                        HStack(spacing: 12) {
                            Rectangle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 0.5)
                            
                            IBLabel(
                                text: "OLD TESTAMENT",
                                font: .regular(.caption)
                            )
                            
                            Rectangle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 0.5)
                        }
                        
                        // MARK: Books grid
                        
                        
                        LazyVGrid(columns: threeColumns, spacing: 12) {
                            ForEach(oldTestament) { book in
                                NavigationLink {
                                    BibleChapterView(bookName: "DDStart", chaptersCount: 40, testamentLabel: "Wht's")
                                } label: {
                                    VStack(spacing: 4) {
                                        IBLabel(
                                            text: book.short,
                                            font: .semibold(.description)
                                        )
                                        
                                        IBLabel (
                                            text: book.chapters,
                                            font: .regular(.caption),
                                            color: .font
                                        )
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .background (
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.secondaryBg)
                                    )
                                    .overlay (
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.border.opacity(0.5), lineWidth: 1)
                                    )
                                }
                            }
                        }
                        
                        // You can add another SectionDivider and grid for NEW TESTAMENT here...
                    }
                }
            }
            .padding(.all, 16)
        }
        .navigationBarBackButtonHidden(true)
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
#Preview {
    BibleReadingView()
}
