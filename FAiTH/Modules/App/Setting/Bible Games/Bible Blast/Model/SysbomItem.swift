//
//  SysbomItem.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 12/25/25.
//

import Foundation
import SwiftUI

struct SysbomItem: Identifiable {
    let id = UUID()
    let title: String
    let systemIcon: String
    let gradient: [Color]
}
