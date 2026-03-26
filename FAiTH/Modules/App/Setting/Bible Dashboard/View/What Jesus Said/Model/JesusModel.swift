//
//  JesusModel.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/11/25.
//

import Foundation

struct JesusCategory: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let count: Int
}

let jesusCategories: [JesusCategory] = [
    .init(icon: "book.fill", title: "The Beatitudes", count: 1),
    .init(icon: "text.bubble.fill", title: "Sermon on the Mount", count: 16),
    .init(icon: "infinity", title: "Prayer & the Spirit", count: 3),
    .init(icon: "book.closed.fill", title: "Parables", count: 27),
    .init(icon: "staroflife.fill", title: "I Am Statements", count: 7),
    .init(icon: "person.2.fill", title: "Encounters", count: 9),
    .init(icon: "scalemass.fill", title: "Commands for Living", count: 7),
    .init(icon: "exclamationmark.triangle.fill", title: "Woes & Warnings", count: 3)
]
