//
//  TabooTopicView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import SwiftUI

struct TabooTopicView: View {
    
    @State private var topics: [Topic] = [
        Topic (
            title: "Hell & Afterlife",
            questionCount: 2,
            questions: [
                Question(title: "Is annihilationism biblical?", views: 7, comments: 0),
                Question(title: "Is hell real and eternal?", views: 4, comments: 0)
            ],
            isExpanded: true
        )
    ]
    
    @Environment(\.dismiss) private var dismiss
    @State private var selectedQuestion: Question?
    
    var body: some View {
        VStack(alignment: .leading,spacing: 20) {
            VStack(alignment: .leading, spacing: 4) {
                IBLabel(text: "Taboo Topics Forum", font: .bold(.title))
                
                IBLabel(text: "Controversial theological questions answered with Biblical truth and scholarly depth. No topic is off-limits when Scripture is our guide.", font: .semibold(.description), color: .font)
            }
            
            VStack(spacing: 12) {
                ForEach($topics) { $topic in
                    TopicSectionView(
                        topic: $topic) { question in
                            selectedQuestion = question
                        }
                }
            }
            
            Spacer()
        }
        .padding()
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                IBBackButton()
            }
        }
        .background(Color.bg.ignoresSafeArea())
        .sheet(item: $selectedQuestion) { question in
            TabooAnsweDetailView(answer: question)
                .presentationDragIndicator(.visible)
        }
    }
}

struct TopicSectionView: View {
    
    @Binding var topic: Topic
    let onQuestionTap: (Question) -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            // Header row
            Button {
                withAnimation {
                    topic.isExpanded.toggle()
                }
            } label: {
                HStack {
                    Image(.bookOffline)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                    
                    IBLabel(text: topic.title, font: .semibold(.largeTitle))
                    
                    Spacer()
                    IBLabel(text: "\(topic.questionCount) questions", font: .regular(.description), color: .font)
                    Image(systemName: "chevron.down")
                        .rotationEffect(.degrees(topic.isExpanded ? 0 : -90))
                        .foregroundColor(.gray)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
            }
            .buttonStyle(.plain)
            
            // Content (questions list)
            if topic.isExpanded {
                VStack(spacing: 0) {
                    ForEach(topic.questions) { question in
                        TopicQuestionRow(question: question, onTap: onQuestionTap)
                        
                        if question.id != topic.questions.last?.id {
                            Divider()
                        }
                    }
                }
                .background(Color.secondaryBg)
                .cornerRadius(10)
            }
        }
        .background (
            RoundedRectangle(cornerRadius: 10).fill(Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.border, lineWidth: 1)
        )
    }
}

struct TopicQuestionRow: View {
    
    let question: Question
    let onTap: (Question) -> Void
    
    var body: some View {
        Button {
            onTap(question)
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                IBLabel(text: question.title,
                        font: .medium(.subtitle))

                HStack(spacing: 8) {
                    Label("\(question.views) views",
                          systemImage: "arrow.up.right")
                    Label("\(question.comments) comments",
                          systemImage: "bubble.left")
                }
                .font(.system(size: 11))
                .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    TabooTopicView()
}
