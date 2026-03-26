//
//  CourseCardList.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import SwiftUI

struct Course: Identifiable {
    let id: Int
    let week: String
    let badge: String
    let title: String
    let subtitle: String
    let lessons: Int
    let minutes: Int
    let completedLessons: Int
    let totalLessons: Int
    let category: String
}

struct CourseCardList: View {
    
    let course: Course
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Top row: week + badge
            HStack {
                IBLabel(text: course.week, font: .semibold(.caption))
                    .padding(.vertical, 4)
                    .padding(.horizontal, 10)
                    .background (
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.gray.opacity(0.1))
                    )

                Spacer()

                IBLabel(text: course.badge, font: .semibold(.caption))
                    .padding(.vertical, 4)
                    .padding(.horizontal, 10)
                    .background (
                        RoundedRectangle(cornerRadius: 999)
                            .fill(Color.green.opacity(0.1))
                    )
                    .foregroundColor(.green)
            }

            // Title + subtitle
            VStack(alignment: .leading, spacing: 4) {
                IBLabel(text: course.title, font: .semibold(.title))
                IBLabel(text: course.subtitle, font: .medium(.description), color: .font)
            }

            // Meta row (lessons + time)
            HStack(spacing: 16) {
                Label("\(course.lessons) lessons", systemImage: "book.closed")
                    .font(.system(size: 12))
                Label("~\(course.minutes) min", systemImage: "clock")
                    .font(.system(size: 12))
            }
            .foregroundColor(.gray)

            // Progress bar
            VStack(alignment: .leading, spacing: 4) {
                IBLabel(text: "Progress", font: .semibold(.description), color: .font)
                ProgressView(value: Double(course.completedLessons),
                             total: Double(course.totalLessons))
                IBLabel(text: "\(course.completedLessons)/\(course.totalLessons)", font: .medium(.description), color: .font)
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }

            Divider()

            // Bottom actions
            HStack {
                Toggle(isOn: .constant(false)) {
                    IBLabel(text: "Completed", font: .medium(.description))
                }
                .labelsHidden()

                Spacer()

                NavigationLink("Continue") {
                    TheologyQuizView()
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 8)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(6)
            }

            HStack {
                IBLabel(text: "Exam: Not Started", font: .medium(.description), color: .font)

                Spacer()

                Button {
                    // take exam
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "doc.text")
                        Text("Take Exam")
                    }
                    .font(.system(size: 12, weight: .medium))
                }
            }
        }
        .padding(16)
        .background (
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.secondaryBg)
        )
        .overlay (
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }
}

//#Preview {
//    CourseCardList(course: <#Course#>)
//}
