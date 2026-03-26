//
//  ExtensionUserInterface.swift
//  FAiTH
//
//  Created by Sheikh Arbaz on 11/22/25.
//

import Foundation
import SwiftUI

enum Inter: String {
    case regular = "Avenir"
    case medium = "Avenir-Medium"
    case heavy = "Avenir-Heavy"
    case bold = "Avenir-Bold"
    case light = "Avenir-Light"
    case black = "Avenir-Black"
}

extension Font {
    static func customfont(_ font: Inter, fontSize: CGFloat) -> Font {
        custom(font.rawValue, size: fontSize)
    }
}
