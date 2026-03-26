//
//  ReplyCardView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/17/25.
//

import SwiftUI

struct ReplyCardView: View {
    
    let reply: Comment
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                Text("🙏")
                IBLabel(text: reply.author,
                        font: .semibold(.footNote),
                        color: .blue)
                IBLabel(text: "\(reply.minutesAgo) minutes ago",
                        font: .regular(.note),
                        color: .font)
                Spacer()
            }
            
            HStack(alignment: .top, spacing: 12) {
                IBLabel(text: "\(reply.score)",
                        font: .regular(.caption),
                        color: .primaryFont)
                
                VStack(alignment: .leading, spacing: 6) {
                    IBLabel(text: reply.text,
                            font: .regular(.caption))
                    
                    HStack(spacing: 16) {
                        Button {
                            print("")
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "arrowshape.turn.up.left")
                                    .foregroundColor(.primary)
                                Text("Reply")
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
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.secondaryBg.opacity(0.9))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.border, lineWidth: 1)
        )
    }
}

#Preview {
    ReplyCardView(reply: .init(author: "arbaz", text: "Very Good", minutesAgo: 2))
}
