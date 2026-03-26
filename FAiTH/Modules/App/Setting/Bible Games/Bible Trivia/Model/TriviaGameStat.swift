//
//  TriviaGameStat.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/17/25.
//

import Foundation
import SwiftUICore

struct StatItem: Identifiable {
    let id = UUID()
    let title: String
    let value: String
    let subtitle: String?
    let icon: String
    let colors: [Color]
}

