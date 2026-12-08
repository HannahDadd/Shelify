//
//  BadgeUnlockedPage.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct BadgeUnlockedPage: View {
    let badges: [Badge]
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Achievement!")
                .font(Font.custom("DynaPuff-Regular", size: 34, relativeTo: .title))
                .padding(.bottom, 16)
            Spacer()
            if badges.count > 1 {
                BadgeLarge(badgeImage: badges[0].getImageName(), badgeTitle: badges[0].getTitle(), badgeText: badges[0].getText())
            } else {
                ScrollView {
                    VStack {
                        ForEach(badges.enumerated(), id: \.offset) { index, element in
                            BadgeSmall(badgeImage: badges[index].getImageName(), badgeTitle: badges[index].getTitle(), badgeText: badges[index].getCompleteText())
                        }
                    }
                }
            }
            Spacer()
            StretchedButton(text: "Next", action: {
                action()
            })
        }
        .padding()
    }
}
