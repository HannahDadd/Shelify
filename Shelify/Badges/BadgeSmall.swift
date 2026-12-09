//
//  BadgeSmall.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct BadgeSmall: View {
    let badge: BadgeType
    let level: Int
    
    var body: some View {
        HStack() {
            if level == 10 {
                Image(badge.imageName)
                    .foregroundColor(Color.gold)
                VStack(alignment: .leading) {
                    Text(badge.badgeName)
                        .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .body))
                    Text("Acheived!")
                        .font(Font.custom("Bellefair-Regular", size: 12, relativeTo: .body))
                }
            } else {
                Image(badge.imageName)
                VStack(alignment: .leading) {
                    Text(badge.badgeName)
                        .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .body))
                    Text("Level: \(level)")
                        .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .body))
                    Text("Next level:  ")
                        .font(Font.custom("Bellefair-Regular", size: 11, relativeTo: .body))
                }
            }
        }
        .padding()
    }
}

