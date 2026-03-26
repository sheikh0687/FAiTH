//
//  TriviaLevelView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/19/25.
//

import SwiftUI

struct TriviaLevelView: View {
    
    @State private var showResults = false
    @State private var timeLeft: Int = 30
    @State private var currentQuestionIndex: Int = 0
    @State private var correctAnswers = 0        // update this when user answers
    private let totalQuestions = 2
    
    private let questions: [QuestionLevelModel] = [
        QuestionLevelModel (
            text: "Which king eliminated Baal worship from Israel?",
            options: ["Jehu", "Josiah", "Hezekiah", "Asa"]
        ),
        QuestionLevelModel (
            text: "Who built the ark?",
            options: ["Moses", "Noah", "David", "Abraham"]
        )
    ]
    
    private let timer = Timer
        .publish(every: 1, on: .main, in: .common)
        .autoconnect()
    
    var body: some View {
        ZStack {
            Color.bg
                .ignoresSafeArea()
            
            if showResults {
                GameCompleteView (
                    correct: correctAnswers,
                    total: totalQuestions,
                    onPlayAgain: resetGame,
                    onChangeDifficulty: {},
                    onViewLeaderboard: {},
                    onBackHome: {}, reviews: [
                        AnswerReview (
                            index: 1,
                            question: "Which king danced before the Lord with all his might?",
                            userAnswerText: "Time expired - no answer",
                            correctAnswerLetter: "A",
                            correctAnswerText: "David",
                            explanation: "David danced before the Lord with all his might when the Ark was brought to Jerusalem (2 Samuel 6:14)."
                        )
                    ]
                )
            } else {
                quizeContent
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                IBBackButton()
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                HStack(spacing: 4) {
                    Image(systemName: "star")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.white)
                    
                    IBLabel (
                        text: "Beginner",
                        font: .medium(.note),
                        color: .white
                    )
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background (
                    RoundedRectangle(cornerRadius: 999)
                        .fill(Color.green)
                )
                .shadow(color: Color.black.opacity(0.15), radius: 2, x: 0, y: 1)
            }
        }
    }
    
    private var quizeContent: some View {
        ScrollView {
            VStack(spacing: 20) {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ProfileStatChip (
                            icon: "bolt",
                            mainText: "Lv.1",
                            secondaryText: "Disciple",
                            tint: .yellow
                        )
                        
                        ProfileStatChip (
                            icon: "star",
                            mainText: "114 XP",
                            secondaryText: nil,
                            tint: .blue
                        )
                        
                        ProfileStatChip (
                            icon: "flame",
                            mainText: "1 day streak",
                            secondaryText: nil,
                            tint: .orange
                        )
                        
                        ProfileStatChip (
                            icon: "rosette",
                            mainText: "0 achievements",
                            secondaryText: nil,
                            tint: .purple
                        )
                    }
                    .padding(.horizontal, 16)
                }
                
                // Top: Level Progress
                VStack(spacing: 4) {
                    HStack {
                        IBLabel (
                            text: "Level Progress",
                            font: .regular(.caption),
                            color: .font
                        )
                        Spacer()
                        IBLabel (
                            text: "14/700 XP",
                            font: .regular(.caption),
                            color: .font
                        )
                    }
                    
                    ProgressView(value: 14, total: 700)
                        .tint(.accentColor)
                        .frame(height: 4)
                }
                
                Spacer(minLength: 4)
                
                let islowTime = timeLeft <= 10
                // Timer
                HStack(spacing: 8) {
                    Image(systemName: "clock")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(islowTime ? Color.red : .blue)
                    
                    VStack(spacing: 0) {
                        
                        IBLabel (
                            text: "\(timeLeft)s",
                            font: .bold(.largeHeadLine),
                            color: islowTime ? Color.red : .primaryFont
                        )
                        
                        IBLabel (
                            text: "Time Left",
                            font: .regular(.description),
                            color: islowTime ? Color.red : .font
                        )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 20)
                .background (
                    RoundedRectangle(cornerRadius: 12)
                        .fill(islowTime ? Color.red.opacity(0.06) : Color.secondaryBg)
                )
                .overlay (
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(islowTime ? Color.red : .border, lineWidth: 1)
                )
//                    .animation(.easeInOut(duration: 0.25), value: .islowTime)
                
                Spacer(minLength: 4)
                
                VStack(spacing: 4) {
                    HStack {
                        IBLabel (
                            text: "Question 1 of 10",
                            font: .regular(.caption),
                            color: .font
                        )
                        Spacer()
                        IBLabel (
                            text: "Score: 0/0",
                            font: .regular(.caption),
                            color: .font
                        )
                    }
                    
                    ProgressView(value: 14, total: 700)
                        .tint(.accentColor)
                        .frame(height: 4)
                }
                
                QuestionCardView(question: questions[currentQuestionIndex])
                
                PowerUpsSection()
                Spacer()
            }
            .padding(16)
        }
        .onReceive(timer) { _ in
            if timeLeft > 0 {
                timeLeft -= 1
            } else {
                goToNextQuestion()
            }
        }

    }
    
    private func goToNextQuestion() {
        if currentQuestionIndex < questions.count - 1 {
            currentQuestionIndex += 1
            timeLeft = 30        // restart timer
        } else {
            // quiz finished – show results or dismiss
            timeLeft = 0
            showResults = true
        }
    }
    
    private func resetGame() {
        currentQuestionIndex = 0
        correctAnswers = 0
        timeLeft = 30
        showResults = false
    }
}

struct ProfileStatChip: View {
    let icon: String
    let mainText: String
    let secondaryText: String?
    let tint: Color
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(tint)
            
            IBLabel(
                text: mainText,
                font: .semibold(.description),
                color: .primaryFont
            )
            
            if let secondaryText {
                IBLabel (
                    text: secondaryText,
                    font: .regular(.caption),
                    color: .font
                )
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background (
            RoundedRectangle(cornerRadius: 6)
                .fill(Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 6)
                .stroke(.border, lineWidth: 1)
        )
    }
}

struct QuestionCardView: View {
    
    let question: QuestionLevelModel
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(alignment: .top, spacing: 12) {
                Image("level")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
                IBLabel (
                    text: question.text,
                    font: .semibold(.subtitle),
                    color: .primaryFont
                )
                .fixedSize(horizontal: false, vertical: true)
                
                Spacer(minLength: 0)
            }
            
            VStack(spacing: 10) {
                ForEach(Array(question.options.enumerated()), id: \.offset) { index, text in
                    OptionRow (
                        letter: "\(Character(UnicodeScalar(65 + index)!))",
                        text: text
                    )
                }
            }
        }
        .padding(16)
        .background (
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 18)
                .stroke(.border, lineWidth: 1)
        )
    }
}

struct OptionRow: View {
    let letter: String
    let text: String
    
    var body: some View {
        
        HStack(spacing: 12) {
            IBLabel (
                text: "\(letter)",
                font: .semibold(.subtitle),
                color: .primaryFont
            )
            .frame(width: 24, alignment: .leading)
            
            IBLabel (
                text: text,
                font: .medium(.description),
                color: .primaryFont
            )
            
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background (
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.bg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 12)
                .stroke(.border, lineWidth: 1)
        )
    }
}

struct PowerUpsSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            // Header: icon + title + currency
            HStack(spacing: 6) {
                
                Spacer()
                
                Image(systemName: "link")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.yellow)

                IBLabel (
                    text: "Power-ups",
                    font: .medium(.description),
                    color: .primaryFont
                )

                IBLabel (
                    text: "0 shekels",
                    font: .medium(.note),
                    color: .primaryFont
                )
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background (
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.secondaryBg)
                )
                .overlay (
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color.border, lineWidth: 1)
                )

                Spacer()
            }

            // Power-up buttons
            HStack(spacing: 8) {
                PowerUpChip(
                    icon: "scissors",
                    title: "50/50",
                    count: 1
                )
                PowerUpChip(
                    icon: "snowflake",
                    title: "Freeze",
                    count: 1
                )
                PowerUpChip(
                    icon: "eye",
                    title: "Reveal",
                    count: 2
                )
            }
        }
    }
}

struct PowerUpChip: View {
    let icon: String
    let title: String
    let count: Int

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.primaryFont.opacity(0.8))

            IBLabel(
                text: title,
                font: .regular(.note),
                color: .primaryFont
            )

            Spacer(minLength: 4)

            Text("\(count)")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(.primaryFont)
                .padding(.horizontal, 6)
                .padding(.vertical, 2)
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.secondaryBg)
                )
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background (
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.bg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.border, lineWidth: 1)
        )
    }
}

#Preview {
    TriviaLevelView()
}
