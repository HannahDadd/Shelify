//
//  BadgeSmall.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct BadgeSmall: View {
    let badgeImage: String
    let badgeTitle: String
    let badgeText: String
    
    var body: some View {
        HStack() {
            Image(badgeImage)
            VStack(alignment: .leading) {
                Text(badgeTitle)
                    .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .body))
                Text(badgeText)
                    .font(Font.custom("Bellefair-Regular", size: 11, relativeTo: .body))
            }
        }
        .padding()
    }
}

