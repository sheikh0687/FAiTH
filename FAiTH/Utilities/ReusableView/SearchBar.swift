//
//  SearchBar.swift
//  MyLedgerBook
//
//  Created by shoaib on 05/09/25.
//

import SwiftUI

struct SearchBar: View {
    
    @Binding var search: String
    
    var body: some View {
        HStack(spacing: 0) {
            IBTextField(placeholder: "Search", text: $search)
            Button {
                
            } label: {
                Image(systemName: "magnifyingglass")
                    .tint(.gray)
            }
            .padding(.all, 8)
        }
        .overlay (
            RoundedRectangle(cornerRadius: 4)
                .stroke(Color(red: 0.91, green: 0.91, blue: 0.91), lineWidth: 1)
        )
        .background(.white)
        .padding(.horizontal, 16)
    }
}
