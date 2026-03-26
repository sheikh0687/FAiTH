//
//  BottomSearchView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/27/25.
//

import SwiftUI

struct BottomSearchView: View {
    @State private var message: String = ""

    var body: some View {
        VStack(spacing: 8) {
            HStack(spacing: 0) {
                TextField (
                    "Ask anything about faith, Scripture, or theology...",
                    text: $message
                )
                .font(.medium(.subtitle))
                .foregroundColor(.font)
                .padding(.horizontal, 12)
                .padding(.vertical, 10)

                Button {
                    // handle send
                } label: {
                    Image(systemName: "paperplane.fill")
                        .font(.system(size: 10))          // smaller icon
                        .foregroundColor(.white)
                        .padding(6)                       // smaller circle
                        .background(Color.blue)
                        .clipShape(Circle())
                }
                .padding(.trailing, 8)
            }
            .background (
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.border, lineWidth: 1)
                    .background (
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.secondaryBg)
                    )
            )

            IBLabel(
                text: "Responses grounded in Biblical wisdom and conservative Christian theology",
                font: .medium(.caption),
                color: .font
            )
            .multilineTextAlignment(.center)
        }
        .padding(.bottom, 12)
    }
}
