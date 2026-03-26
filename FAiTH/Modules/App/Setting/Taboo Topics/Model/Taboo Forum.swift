//
//  Taboo Forum.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import Foundation

struct Topic: Identifiable {
    let id = UUID()
    let title: String       // e.g. "Hell & Afterlife"
    let questionCount: Int  // e.g. 2
    var questions: [Question]
    var isExpanded: Bool = false
}

struct Question: Identifiable {
    let id = UUID()
    let title: String       // e.g. "Is annihilationism biblical?"
    let views: Int
    let comments: Int
}
