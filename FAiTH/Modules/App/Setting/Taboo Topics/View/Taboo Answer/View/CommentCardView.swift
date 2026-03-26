//
//  CommentCardView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/17/25.
//

import SwiftUI

struct CommentCardView: View {
    
    let comment: Comment
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Text("🙏")
                IBLabel(text: comment.author,
                        font: .semibold(.footNote),
                        color: .colorButton)
                IBLabel(text: "\(comment.minutesAgo) minuted ago",
                        font: .regular(.note),
                        color: .font)
                Spacer()
            }
            
            HStack(alignment: .top, spacing: 12) {
                IBLabel(text: "\(comment.score)",
                        font: .regular(.description),
                        color: .primaryFont)
                
                VStack(alignment: .leading, spacing: 6) {
                    IBLabel(text: comment.text,
                            font: .regular(.description))
                    
                    HStack(spacing: 16) {
                        Button {
                            print("")
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "arrowshape.turn.up.left")
                                    .foregroundColor(.primary)
                                Text("Reply (\(comment.replies.count))")
                            }
                        }

                        Button {} label: {
                            HStack(spacing: 4) {
                                Image(systemName: "trash")
                                    .foregroundColor(.primary)
                                Text("Delete")
                            }
                        }
                    }
                    .font(.regular(.note))
                    .foregroundColor(.font)
                }
            }
            
            if !comment.replies.isEmpty {
                VStack(spacing: 8) {
                    ForEach(comment.replies) { reply in
                        ReplyCardView(reply: reply)
                    }
                }
                .padding(.leading, 12)
            }
        }
        .padding(14)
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
    CommentCardView(comment: .init(author: "aa", text: "aasas", minutesAgo: 1))
}
