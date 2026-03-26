//
//  FeatureModel.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/11/25.
//

import Foundation

struct Saying: Identifiable {
    let id = UUID()
    let category: String
    let title: String
    let excerpt: String
    let reference: String
}

let featuredSayings: [Saying] = [
    .init(category: "THE BEATITUDES",
          title: "The Beatitudes",
          excerpt: "\"Jesus’s blessings on the poor in spirit, mourners, meek, and those who hunger for righteousness\"",
          reference: "Matthew 5:3-12"),
    .init(category: "SERMON ON THE MOUNT",
          title: "Salt and Light",
          excerpt: "\"You are the salt of the earth and the light of the world\"",
          reference: "Matthew 5:13-16"),
    .init(category: "SERMON ON THE MOUNT",
          title: "Fulfilling the Law",
          excerpt: "\"Jesus did not come to abolish but to fulfill the Law and Prophets\"",
          reference: "Matthew 5:17-20"),
    .init(category: "SERMON ON THE MOUNT",
          title: "Anger and Reconciliation",
          excerpt: "\"Teaching on anger, insults, and the importance of reconciliation\"",
          reference: "Matthew 5:21-26")
]
