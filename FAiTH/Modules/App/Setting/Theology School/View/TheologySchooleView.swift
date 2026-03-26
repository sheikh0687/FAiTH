//
//  TheologySchooleView.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import SwiftUI

struct TheologySchooleView: View {
    
    @State private var selectedTab: String = "All"
    
    let tabs = ["All", "Salvation", "Foundations", "Church", "God", "End Times", "Spirit", "Applied"]
    
    // Dummy data
    let courses: [Course] = [
        Course(id: 1,
               week: "Week 1",
               badge: "basics",
               title: "Inerrancy and Infallibility 101",
               subtitle: "Understand the trustworthiness and complete reliability of Scripture as God's inspired Word",
               lessons: 6,
               minutes: 30,
               completedLessons: 0,
               totalLessons: 6,
               category: "Foundations")
    ]

    var filteredCourses: [Course] {
        // TEMP: always show all until real categories are wired
        courses

//        if selectedTab == "All" { return courses }
//        return courses.filter { $0.category == selectedTab }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            header
            tabsBar
            
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(filteredCourses) { course in
                        CourseCardList(course: course)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
        }
        .background(Color(.bg))
        .navigationBarBackButtonHidden(true)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                IBBackButton()
            }
        }
    }
}

extension TheologySchooleView {
    
    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            
            HStack {
                Label("Theology Bible School", systemImage: "graduationcap.fill")
                    .font(.bold(.title))
                    .foregroundColor(.primary)
                Spacer()
                VStack(alignment: .trailing, spacing: 4) {
                    
                    NavigationLink {
                        TheologySclResultView()
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "trophy")
                            Text("Results")
                        }
                        .foregroundColor(.primary)
                        .font(.subheadline)
                    }

                    HStack(spacing: 4) {
                        Text("Progress: 0/120")
                            .foregroundColor(.gray)
                            .font(.caption)
                        ProgressView(value: 0, total: 120)
                            .frame(width: 80)
                    }
                }
            }
            .padding()
            .background(Color.secondaryBg)

        }
    }

    private var tabsBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(tabs, id: \.self) { tab in
                    Button {
                        selectedTab = tab
                    } label: {
                        IBLabel(text: tab, font: .medium(.description))
                            .padding(.vertical, 8)
                            .padding(.horizontal, 20)
                            .background (
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(selectedTab == tab ? Color.blue : Color.clear)
                            )
                            .foregroundColor(selectedTab == tab ? .white : .black)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Color.bg)
        }
    }
}

#Preview {
    TheologySchooleView()
}
