//
//  StoryModel.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/4/25.
//

import Foundation

enum TestamentTab: String {
    case old = "Old Testament (149)"
    case new = "New Testament (90)"
}

struct BibleStory: Identifiable {
    let id = UUID()
    let imageName: String
    let reference: String      // e.g. "Genesis 1:1–5"
    let chapterLabel: String   // e.g. "CHAPTER 1"
    let title: String          // e.g. "In The Beginning"
    let scenesCount: Int       // e.g. 7
}
