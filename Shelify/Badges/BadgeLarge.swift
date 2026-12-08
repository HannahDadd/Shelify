//
//  BadgeLarge.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct BadgeLarge: View {
    let badgeImage: String
    let badgeTitle: String
    let badgeText: String
    
    var body: some View {
        VStack(alignment: .center, spacing: 15) {
            Image(badgeImage)
            Text(badgeTitle)
                .font(Font.custom("DynaPuff-Regular", size: 24, relativeTo: .headline))
                .multilineTextAlignment(.center)
            Text(badgeText)
                .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .body))
        }
        .padding()
    }
}
