//
//  GameCompleteView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/20/25.
//

import SwiftUI

struct GameCompleteView: View {
    
    let correct: Int
    let total: Int
    let onPlayAgain: () -> Void
    let onChangeDifficulty: () -> Void
    let onViewLeaderboard: () -> Void
    let onBackHome: () -> Void
    let reviews: [AnswerReview]
    
    private var percentText: String {
        guard total > 0 else { return "0%" }
        let percent = Int((Double(correct) / Double(total)) * 100)
        return "\(percent)%"
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // Top Header
            VStack(spacing: 16) {
                Image(systemName: "trophy")
                    .font(.system(size: 44, weight: .semibold))
                    .foregroundColor(.colorButton)
                
                VStack(spacing: 6) {
                    IBLabel (
                        text: "Game Completed",
                        font: .semibold(.midHeadLine),
                        color: .primaryFont
                    )
                    
                    IBLabel (
                        text: "Great job! Here are your results:",
                        font: .regular(.description),
                        color: .font
                    )
                }
                
                IBLabel (
                    text: percentText,
                    font: .bold(.heavyLarge),
                    color: .colorButton
                )
                
                IBLabel (
                    text: "\("You got \(correct) out of \(total) questions correct")",
                    font: .medium(.subtitle),
                    color: .font
                )
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 10) {
                        Button(action: onPlayAgain) {
                            HStack(spacing: 6) {
                                Image(systemName: "gobackward")
                                Text("Play Again")
                            }
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background (
                                RoundedRectangle(cornerRadius: 10)
                                    .fill(Color.colorButton)
                            )
                        }
                        
                        Button(action: onChangeDifficulty) {
                            Text("Change Difficulty")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.primaryFont)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background (
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(.border)
                                )
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    
                    HStack(spacing: 10) {
                        Button(action: onViewLeaderboard) {
                            HStack(spacing: 6) {
                                Image(systemName: "list.bullet")
                                Text("View Leaderboard")
                            }
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background (
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(.border)
                            )
                        }
                        
                        Button(action: onBackHome) {
                            HStack(spacing: 6) {
                                Image(systemName: "house")
                                Text("Back to Home")
                            }
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background (
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(.border)
                            )
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                }
                
            }
            .padding(20)
            .background (
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.secondaryBg)
            )
            .overlay (
                RoundedRectangle(cornerRadius: 18)
                    .stroke(.border, lineWidth: 1)
            )
            
            // Answer Header
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 4) {
                        Image(systemName: "xmark.circle")
                            .foregroundColor(.red)
                        IBLabel (
                            text: "Review Your Missed Questions",
                            font: .semibold(.title),
                            color: .primaryFont
                        )
                    }
                    
                    IBLabel (
                        text: "Study these 10 questions to improve your knowledge",
                        font: .regular(.description),
                        color: .font
                    )
                }
                
                ForEach(reviews, id: \.index) { review in
                    AnswerReviewCardView(review: review)
                }
            }
            .padding(20)
            .background (
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.secondaryBg)
            )
            .overlay (
                RoundedRectangle(cornerRadius: 18)
                    .stroke(.border, lineWidth: 1)
            )
        }
        .padding(16)
    }
}

struct AnswerReviewCardView: View {
    
    let review: AnswerReview
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            // Question Title
            HStack(alignment: .top, spacing: 4) {
                IBLabel (
                    text: "\(review.index).",
                    font: .semibold(.subtitle),
                    color: .primaryFont
                )
                
                IBLabel (
                    text: review.question,
                    font: .semibold(.description),
                    color: .primaryFont
                )
                
                Spacer()
            }
            
            HStack(spacing: 6) {
                Image(systemName: "xmark.circle")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.red)
                
                IBLabel (
                    text: "Your answer: \(review.userAnswerText)",
                    font: .medium(.description),
                    color: .red
                )
            }
            
            HStack(spacing: 6) {
                Image(systemName: "checkmark.circle")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.green)
                
                IBLabel (
                    text: "Correct answer (\(review.correctAnswerLetter)) : \(review.correctAnswerText)",
                    font: .medium(.description),
                    color: .green
                )
            }
            
            Divider()
                .frame(height: 1)
            
            IBLabel (
                text: review.explanation,
                font: .regular(.description),
                color: .font
            )
            .fixedSize(horizontal: false, vertical: true)
            .padding(.top, 4)
        }
        .padding(12)
        .background (
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.red.opacity(0.04))
        )
        .overlay (
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.red.opacity(0.25), lineWidth: 1)
        )
    }
}

#Preview {
    GameCompleteView(correct: 1, total: 1, onPlayAgain: {
        print("back")
    }, onChangeDifficulty: {
        print("back")
    }, onViewLeaderboard: {
        print("Navigate")
    }, onBackHome: {
        print("Navigate")
    }, reviews: [
        .init (
            index: 1,
            question: "Which king danced before the Lord with all his might?",
            userAnswerText: "Time expired - no answer",
            correctAnswerLetter: "A",
            correctAnswerText: "David",
            explanation: "David danced before the Lord with all his might when the Ark was brought to Jerusalem (2 Samuel 6:14)."
        )
    ])
}
