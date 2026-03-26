//
//  JesusSayingDtView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/16/25.
//

import SwiftUI

struct JesusSayingDtView: View {
    
    @Environment(\.dismiss) var dismiss
    
    let saying: Saying
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color.secondaryBg
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack(spacing: 6) {
                            Image(systemName: "bookmark")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.accentColor)

                            IBLabel(text: saying.category.uppercased(),
                                    font: .regular(.footNote),
                                    color: .font)
                        }
                        
                        IBLabel(text: saying.title,
                                font: .semibold(.subtitle),
                                color: .primaryFont)
                        
                        IBLabel(text: saying.reference,
                                font: .regular(.footNote),
                                color: .font)
                    }
                    
                    Spacer()
                    
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.secondary)
                            .padding(8)
                    }
                }
                
                VStack(alignment: .leading, spacing: 12) {
                    IBLabel(text: "\"\(saying.excerpt)\"",
                            font: .medium(.description),
                            color: .font
                    )
                    .fixedSize(horizontal: false, vertical: true)
                    
                    Divider()
                        .background(Color.secondaryBg.opacity(0.12))
                    
                    IBLabel (
                        text: "Also in: Luke 6:20-26",
                        font: .regular(.footNote),
                        color: .font
                    )
                }
                .padding(16)
                .background (
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color.bg)
                )
                .overlay (
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(Color.border.opacity(0.5), lineWidth: 1)
                )
                
                HStack(spacing: 28) {
                    action(icon: "heart", label: "Saved")
                    action(icon: "doc.on.doc", label: "Copy")
                    action(icon: "square.and.arrow.up", label: "Share")
                }
                .padding(.top, 4)
                
                Divider()
                    .background(Color.secondaryBg.opacity(0.12))

                Button {
                    print("Read Full Description")
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "book")
                        IBLabel(
                            text: "Read Full Context",
                            font: .medium(.description),
                            color: .primaryFont )
                    }
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .background(
                        RoundedRectangle(cornerRadius: 25, style: .continuous)
                            .fill(Color.bg)
                            .overlay (
                                RoundedRectangle(cornerRadius: 25, style: .continuous)
                                    .stroke(Color.border, lineWidth: 1)
                            )
                    )
                }

                Spacer()
            }
            .padding(20)
        }
    }
    
    private func action(icon: String, label: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.primary)

            IBLabel(text: label,
                    font: .regular(.footNote),
                    color: .font)
        }
    }
}

#Preview {
JesusSayingDtView(saying: .init(category: "hhk", title: "jjkj", excerpt: "hkh", reference: "ui"))
}
