//
//  ChapterDetailView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/2/25.
//

import SwiftUI

struct ChapterDetailView: View {
    
    let bookName: String      // e.g. "Exodus"
    let chapterIndex: Int     // 1-based
    let totalChapters: Int    // e.g. 40

    // Replace with your real verses text
    let chapterTitle: String = "Israel Increases Greatly in Egypt"
    let chapterBody: String = "These are the names of the sons of Israel who came to Egypt with Jacob, each with his household: Reuben, Simeon, Levi, and Judah, Issachar, Zebulun, and Benjamin, Dan and Naphtali, Gad and Asher. All the descendants of Jacob were seventy persons; Joseph was already in Egypt. Then Joseph died, and all his brothers and all that generation. But the people of Israel were fruitful and increased greatly; they multiplied and grew exceedingly strong, so that the land was filled with them. Pharaoh Oppresses Israel Now there arose a new king over Egypt, who did not know Joseph. And he said to his people, “Behold, the people of Israel are too many and too mighty for us. Come, let us deal shrewdly with them, lest they multiply, and, if war breaks out, they join our enemies and fight against us and escape from the land.” Therefore they set taskmasters over them to afflict them with heavy burdens. They built for Pharaoh store cities, Pithom and Raamses. But the more they were oppressed, the more they multiplied and the more they spread abroad. And the Egyptians were in dread of the people of Israel. So they ruthlessly made the people of Israel work as slaves and made their lives bitter with hard service, in mortar and brick, and in all kinds of work in the field. In all their work they ruthlessly made them work as slaves.  Then the king of Egypt said to the Hebrew midwives, one of whom was named Shiphrah and the other Puah, “When you serve as midwife to the Hebrew women and see them on the birthstool, if it is a son, you shall kill him, but if it is a daughter, she shall live.” But the midwives feared God and did not do as the king of Egypt commanded them, but let the male children live. So the king of Egypt called the midwives and said to them, “Why have you done this, and let the male children live?” The midwives said to Pharaoh, “Because the Hebrew women are not like the Egyptian women, for they are vigorous and give birth before the midwife comes to them.” So God dealt well with the midwives. And the people multiplied and grew very strong. And because the midwives feared God, he gave them families. Then Pharaoh commanded all his people, “Every son that is born to the Hebrews you shall cast into the Nile, but you shall let every daughter live.”"   // placeholder string

    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            // MARK: Scrollable reading content
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    IBLabel (
                        text: chapterTitle,
                        font: .semibold(.subtitle)
                    )
                    
                    IBLabel(
                        text: chapterBody,
                        font: .regular(.description),
                        color: .font
                    )
                    .multilineTextAlignment(.leading)
                }
                .padding(.horizontal, 32)
                .padding(.top, 24)
                .padding(.bottom, 32)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            // MARK: Bottom navigation bar
            HStack {
                Button(action: goToPrevious) {
                    HStack(spacing: 6) {
                        Image(systemName: "chevron.left")
                        IBLabel(
                            text: "Previous",
                            font: .regular(.description),
                            color: chapterIndex > 1 ? .font : .gray
                        )
                    }
                }
                .disabled(chapterIndex == 1)
                
                Spacer()
                
                IBLabel(
                    text: "\(bookName) \(chapterIndex) of \(totalChapters)",
                    font: .regular(.caption),
                    color: .font
                )
                
                Spacer()
                
                Button(action: goToNext) {
                    HStack(spacing: 6) {
                        IBLabel(
                            text: "Next",
                            font: .regular(.description),
                            color: chapterIndex < totalChapters ? .font : .gray
                        )
                        Image(systemName: "chevron.right")
                    }
                }
                .disabled(chapterIndex == totalChapters)
            }
            .padding(.horizontal, 32)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 0)
                    .fill(Color.secondaryBg)
                    .shadow(color: .black.opacity(0.04), radius: 4, x: 0, y: -2)
            )
        }
        .background(Color.bg.ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .navigationTitle("\(bookName) \(chapterIndex)")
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
    
    // MARK: Navigation callbacks – wire these to your coordinator/router
    private func goToPrevious() {
        // e.g. change some binding or call delegate
    }

    private func goToNext() {
        // e.g. change some binding or call delegate
    }
}

//#Preview {
//    ChapterDetailView()
//}
