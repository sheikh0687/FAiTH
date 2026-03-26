//
//  AppHeaderView.swift
//  MyLedgerBook
//
//  Created by shoaib on 05/09/25.
//

import SwiftUI

struct AppHeaderView: View {
    
    var body: some View {
        HStack {
            Image("logo")
                .resizable()
                .scaledToFit()
                .frame(width: 100)
            
//                IBLabel(text: "Welcome To FAiTH", font: .semibold(.headLine),color: .black)

            Spacer()
//            Button {
//                
//            } label: {
//                Image("vertical")
//                    .resizable()
////                        .scaledToFit()?
//                    .frame(width: 40, height: 35)
//                    .tint(.gray)
//            }
        }
        .padding(.top, 8)
    }
}

#Preview {
    AppHeaderView()
}
