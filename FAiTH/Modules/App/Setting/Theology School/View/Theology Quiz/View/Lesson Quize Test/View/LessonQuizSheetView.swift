//
//  LessonQuizSheetView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/30/25.
//

import SwiftUI

struct LessonQuizSheetView: View {

    @Environment(\.dismiss) var dismiss
    @State private var selectedIndex: Int? = nil
    @State private var currentQuestion = 0

    private let totalQuestions = 2
    private let options = [
        "A. Partially inspired by God",
        "B. Written by holy men only",
        "C. A collection of human wisdom",
        "D. God-breathed and inspired"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    IBLabel(text: "Lesson Quiz",
                            font: .semibold(.title))
                    IBLabel(text: "Answer all questions to complete the quiz. Passing score: 80%",
                            font: .regular(.description),
                            color: .font)
                }
                Spacer()
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.primary)
                }
            }

            // Question progress bar row
            HStack {
                IBLabel(text: "Question \(currentQuestion + 1) of \(totalQuestions)",
                        font: .semibold(.caption))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.gray.opacity(0.15))
                    )

                Spacer()

                IBLabel(text: "50% Complete",
                        font: .regular(.footNote),
                        color: .font)
            }

            ProgressView(value: Double(currentQuestion + 1),
                         total: Double(totalQuestions))
                .tint(Color.blue)

            // Question card
            VStack(alignment: .leading, spacing: 16) {
                IBLabel(
                    text: "According to 2 Timothy 3:16, what is Scripture?",
                    font: .semibold(.headLine)
                )

                VStack(spacing: 10) {
                    ForEach(options.indices, id: \.self) { index in
                        Button {
                            selectedIndex = index
                        } label: {
                            HStack(spacing: 12) {
                                Circle()
                                    .strokeBorder(Color.blue, lineWidth: 2)
                                    .background(
                                        Circle()
                                            .fill(selectedIndex == index ? Color.blue : Color.clear)
                                    )
                                    .frame(width: 18, height: 18)

                                IBLabel(
                                    text: options[index],
                                    font: .regular(.description)
                                )

                                Spacer()
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.secondaryBg)
            )

            Spacer()

            Button {
                // handle next / submit
                if currentQuestion < totalQuestions - 1 {
                    currentQuestion += 1
                    selectedIndex = nil
                }
            } label: {
                IBLabel(text: "Next Question",
                        font: .semibold(.description),
                        color: .white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.blue)
                    )
            }

        }
        .padding(16)
        .background(Color.bg)
    }
}
#Preview {
    LessonQuizSheetView()
}
