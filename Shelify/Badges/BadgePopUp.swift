//
//  BadgePopUp.swift
//  Shelfify
//
//  Created by Hannah Dadd on 09/12/2026.
//

import SwiftUI

struct BadgePopUp: View {
    let badge: BadgeType
    @Binding var showModal: Bool
    
    var body: some View {
        ZStack {
            VStack(alignment: .center, spacing: 15) {
                Image(badge.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 150)
                Text(badge.badgeName)
                    .font(Font.custom("DynaPuff-Regular", size: 24, relativeTo: .headline))
                    .multilineTextAlignment(.center)
                Text(badge.badgeDescription)
                    .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .body))
            }
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                    .shadow(color: Color.gray.opacity(0.4), radius: 4)
            )
            .padding(50)
        }
    }
}
