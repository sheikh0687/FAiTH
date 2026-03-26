//
//  QuestionDetailView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import SwiftUI

struct TabooAnsweDetailView: View {
    
    let answer: Question   // use real model
    
    @State private var commentText: String = ""
    @State private var replies: [Comment] = [
        Comment(author: "MarkofNineve825", text: "work well", minutesAgo: 1)
    ]
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 16) {
                    // HEADER CARD
                    header
                    discussionSection
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 24)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                IBBackButton()
            }
        }
    }
    
    private var header: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                IBLabel (
                    text: answer.title,
                    font: .bold(.midHeadLine)
                )
                
                HStack(spacing: 12) {
                    IBLabel (
                        text: "\(answer.views) views",
                        font: .medium(.description),
                        color: .font
                    )
                    IBLabel (
                        text: "\(replies.count) comments",
                        font: .medium(.description),
                        color: .font
                    )
                }
            }
            
            IBLabel(text: """
                Simply Put (Child-Friendly Level) Annihilationism says that people who reject Jesus will be destroyed and stop existing. The Bible teaches instead that there is an eternal punishment for sin, while those who love and trust Jesus receive eternal life. God is fair and kind—He warns us clearly and offers salvation through Christ.

                Theological Depth Definition and framing: Annihilationism (sometimes called “conditional immortality”) claims the wicked are finally destroyed and cease to exist, rather than experiencing eternal conscious punishment (ECP). Conservative evangelical theology has consistently held that Scripture teaches ECP.

                Key passages:

                Matthew 25:46: Jesus contrasts “eternal life” with “eternal punishment.” The same adjective aionios (“eternal”) modifies both. If life is everlasting, punishment is equally everlasting. Jesus uses the word kolasis (“punishment”), not “annihilation.”
                2 Thessalonians 1:9: “They will suffer the punishment of eternal destruction, away from the presence of the Lord.” As many conservative scholars note, “destruction” (olethros) means ruin, not non-existence. The MacArthur Study Bible comments, “destruction means ruin and does not involve annihilation, but rather a new state of conscious being that is significantly worse than the first” (cf. Rev. 20:14–15).
                Revelation 14:10–11: The worshipers of the
                """, font: .semibold(.description), color: .primaryFont)
        }
        .padding(16)
        .background (
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 14)
                .stroke(Color.border, lineWidth: 1)
        )
    }
    
    private var discussionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            HStack(spacing: 6) {
                Image(systemName: "bubble.left.and.bubble.right")
                IBLabel(text: "Discussion (\(replies.count))",
                        font: .semibold(.subtitle))
            }
            
            VStack(alignment: .leading, spacing: 8) {
                TextEditor(text: $commentText)
                    .font(.regular(.description))
                    .frame(minHeight: 90)
                    .background(Color.clear)
                    .padding(10)
                    .background (
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.bg)
                    )
                    .overlay (
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.border, lineWidth: 1)
                    )
                    .overlay (
                        Group {
                            if commentText.isEmpty {
                                IBLabel(text: "Share your thoughts on this topic...", font: .regular(.description), color: .font)
                                    .padding(.horizontal, 18)
                                    .padding(.vertical, 14)
                                    .allowsHitTesting(false)
                            }
                        }, alignment: .topLeading
                    )
                
                Button(action: postComment) {
                    HStack {
                        Image(systemName: "paperplane.fill")
                        Text("Post Comment")
                    }
                    .font(.medium(.description))
                    .foregroundColor(.white)
                    .frame(width: 150)
                    .padding(.vertical, 10)
                    .background (
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.colorButton)
                    )
                }
            }
            
            VStack(spacing: 8) {
                ForEach(replies) { comment in
                    CommentCardView(comment: comment)
                }
            }
        }
    }
    
    private func postComment() {
        let trimmed = commentText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let new = Comment(author: "You",
                          text: trimmed,
                          minutesAgo: 0,
                          score: 0,
                          replies: [])
        replies.append(new)
        commentText = ""
    }
}

#Preview {
    TabooAnsweDetailView(answer: .init(title: "hh", views: 1, comments: 1))
}
