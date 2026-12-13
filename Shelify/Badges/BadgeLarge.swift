//
//  BadgeLarge.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct BadgeLarge: View {
    let badge: BadgeType
    let level: Int
    
    var body: some View {
        VStack(alignment: .center, spacing: 15) {
            Image(badge.imageName)
            Text(badge.badgeName)
                .font(Font.custom("DynaPuff-Regular", size: 24, relativeTo: .headline))
                .multilineTextAlignment(.center)
            Text(badge.getCurrentLevelText(level: level))
                .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .body))
        }
        .padding()
    }
}
