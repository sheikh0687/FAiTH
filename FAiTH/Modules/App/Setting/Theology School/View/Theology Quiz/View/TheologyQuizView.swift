//
//  TheologyQuizView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/30/25.
//

import SwiftUI

struct TheologyQuizView: View {
    
    @State private var showAnswer = false
    @State private var showQuizSheet = false
    
    @State private var currentIndex = 0
    
    let questions = [
        "What does biblical inerrancy mean?",
        "How is Scripture inspired by God?",
        "Why is inerrancy important for doctrine?",
        "How does inerrancy relate to infallibility?",
        "What objections to inerrancy exist today?"
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Top row: back + titles
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 8) {
                        IBLabel (
                            text: "Week 1",
                            font: .semibold(.caption)
                        )
                        .padding(.vertical, 3)
                        .padding(.horizontal, 8)
                        .background (
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.gray.opacity(0.1))
                        )

                        Spacer()

                        IBLabel(
                            text: "0/6 lessons",
                            font: .regular(.footNote),
                            color: .font
                        )
                    }
                    
                    IBLabel (
                        text: "Inerrancy and Infallibility 101",
                        font: .semibold(.title)
                    )

                    IBLabel(
                        text: "Understand the trustworthiness and complete reliability of Scripture as God's inspired Word",
                        font: .regular(.description),
                        color: .font
                    )
                    .lineLimit(2)
                }
            }

            // Progress row
            VStack(alignment: .leading, spacing: 4) {
                IBLabel(
                    text: "Course Progress",
                    font: .regular(.footNote),
                    color: .font
                )

                ProgressView(value: 0, total: 6)
                    .progressViewStyle(.linear)
            }
            
            Spacer()
            // Question card
            VStack(spacing: 0) {
                if showAnswer {
                    // ANSWER MODE
                    VStack(alignment: .leading, spacing: 8) {
                        // Question header bar
                        IBLabel(
                            text: "Question:",
                            font: .semibold(.caption)
                        )
                        .padding(.top, 8)

                        IBLabel(
                            text: questions[currentIndex],
                            font: .regular(.description)
                        )

                        Divider()
                            .padding(.vertical, 4)

                        // “Answer” title
                        IBLabel(
                            text: "Answer",
                            font: .semibold(.description)
                        )

                        // Scrollable long answer
                        ScrollView {
                            VStack(alignment: .leading, spacing: 6) {
                                IBLabel(
                                    text: "[Definition]",
                                    font: .semibold(.note)
                                )

                                IBLabel(
                                    text: "Verbal plenary inspiration is the doctrine that the Bible, in its entirety, is divinely inspired, such that every word is precisely what God intended...",
                                    font: .regular(.description),
                                    color: .font
                                )
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(12)
                    .frame(maxHeight: 220)

                } else {
                    // QUESTION MODE
                    ZStack {
                        Color.secondaryBg
                        IBLabel (
                            text: questions[currentIndex],
                            font: .regular(.description)
                        )
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                    }
                    .frame(height: 180)
                }

                Divider()

                Button {
                    withAnimation { showAnswer.toggle() }
                } label: {
                    IBLabel(
                        text: showAnswer ? "See Question" : "Tap to reveal answer",
                        font: .regular(.footNote),
                        color: .font
                    )
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                }
                
                Button {
                    // handle take quiz tap
                    showQuizSheet = true
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "doc.text.magnifyingglass")
                            .foregroundColor(.gray)
                        IBLabel(
                            text: "Take Quiz to Test Your Knowledge",
                            font: .regular(.description)
                        )
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background (
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.secondaryBg)      // or Color.blue if you prefer
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray.opacity(0.8), lineWidth: 0.5)   // dark blue border
                    )
                    .padding()
                }
                .padding(.top, 8)
            }
            .background (
                RoundedRectangle(cornerRadius: 12).fill(Color.secondaryBg)
            )
            .overlay (
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.border, lineWidth: 1)
            )

            // Bottom controls
            VStack(spacing: 12) {
                
                HStack {
                    Button {
                        // previous
                        if currentIndex > 0 {
                            currentIndex -= 1
                            showAnswer = false
                        }
                    } label: {
                        HStack {
                            Image(systemName: "chevron.left")
                            IBLabel(text: "Previous",
                                    font: .regular(.description))
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.secondaryBg, lineWidth: 1)
                        )
                    }
                    .disabled(currentIndex == 0)
                    
                    Spacer()
                    
                    Button {
                        // next
                        if currentIndex < questions.count - 1 {
                            currentIndex += 1
                            showAnswer = false
                        }
                    } label: {
                        HStack {
                            IBLabel(text: "Next",
                                    font: .semibold (.description),
                                    color: .white)
                            Image(systemName: "chevron.right")
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.blue)
                        )
                    }
                    .disabled(currentIndex == questions.count - 1)
                }
                
                VStack(spacing: 6) {
                    Button {
                        // take exam
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "arrow.triangle.2.circlepath")
                            IBLabel(text: "Take Exam",
                                    font: .semibold(.description))
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 8)
                        .background (
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.secondaryBg, lineWidth: 1)
                        )
                    }
                    
                    IBLabel(
                        text: "Pass all lesson quizzes (80%+) to unlock",
                        font: .regular(.footNote),
                        color: .font
                    )
                }
                
                HStack(spacing: 4) {
                    ForEach(0..<questions.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentIndex ? Color.blue : Color.gray.opacity(0.4))
                            .frame(width: 8, height: 8)
                    }
                }
            }
            
            Spacer()

        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.bg)
        .sheet(isPresented: $showQuizSheet) {
            LessonQuizSheetView()
                .presentationDetents([.large])
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                IBBackButton()
            }
        }
    }
}

#Preview {
    TheologyQuizView()
}
