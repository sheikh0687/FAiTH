//
//  LineSeperator.swift
//  MyLedgerBook
//
//  Created by shoaib on 28/08/25.
//

import SwiftUI

struct IBSeparatorLineComponent : View {
    
    let width: CGFloat
    let height: CGFloat
    
    var body: some View {
        Rectangle()
            .foregroundColor(Color.gray).opacity(0.78)
            .frame(width: width, height: height, alignment: .center)
            .padding(.horizontal, 0)
    }
}
