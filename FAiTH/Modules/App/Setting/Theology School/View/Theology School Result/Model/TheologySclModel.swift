//
//  TheologySclModel.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/30/25.
//

import Foundation
import SwiftUICore

struct ProgressCardModel: Identifiable {
    let id = UUID()
    let title: String
    let valueText: String
    let subtitle: String
    let systemIcon: String
    let showBar: Bool
    let progress: Double
}

struct CertTier: Identifiable {
    let id = UUID()
    let name: String
    let percentText: String
    let color: Color
    let icon: String
}
