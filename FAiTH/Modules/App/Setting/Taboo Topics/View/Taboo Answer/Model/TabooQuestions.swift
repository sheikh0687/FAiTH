//
//  TabooQuestions.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/29/25.
//

import Foundation

struct TabooAnswers: Identifiable {
    let id = UUID()
    let title: String
    let views: Int
    let comments: Int
    
    // static content for now
    let body: String = """
Simply Put (Child-Friendly Level) Annihilationism says that people who reject Jesus will be destroyed and stop existing. The Bible teaches instead that there is an eternal punishment for sin, while those who love and trust Jesus receive eternal life.
"""
}

struct Comment: Identifiable {
    let id = UUID()
    let author: String
    let text: String
    let minutesAgo: Int
    var score: Int = 0
    var replies: [Comment] = []
}
