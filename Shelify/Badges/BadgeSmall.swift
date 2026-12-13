//
//  BadgeSmall.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct BadgeSmall: View {
    @State var showModal: Bool = false
    let badge: BadgeType
    let level: Int
    
    var body: some View {
        ZStack {
            HStack(spacing: 12) {
                if level == 10 {
                    Image(badge.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 90)
                        .colorMultiply(Color.gold)
                    VStack(alignment: .leading) {
                        Text(badge.badgeName)
                            .font(Font.custom("DynaPuff-Regular", size: 14, relativeTo: .headline))
                        Text("You've maxed out this badge!")
                            .font(Font.custom("Bellefair-Regular", size: 12, relativeTo: .body))
                        Spacer()
                    }
                    Spacer()
                } else if level == 0 {
                    Image(badge.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 70)
                        .grayscale(1.0)
                    VStack(alignment: .leading) {
                        Text(badge.badgeName)
                            .font(Font.custom("DynaPuff-Regular", size: 14, relativeTo: .headline))
                        Text("Level: \(level)")
                            .font(Font.custom("Bellefair-Regular", size: 32, relativeTo: .body))
                        Text("Next level: \(badge.getNextLevelText(level: level))")
                            .font(Font.custom("Bellefair-Regular", size: 11, relativeTo: .body))
                        Spacer()
                    }
                    Spacer()
                } else {
                    Image(badge.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 70)
                        .padding(6)
                        .overlay(
                            Circle()
                                .trim(from: 0.0, to: CGFloat((Double(level) * 0.1)))
                            //                            .trim(from: 0.0, to: 0.5)
                                .stroke(Color.badgeCircle,
                                        style: StrokeStyle(lineWidth: 6, lineCap: .round)
                                       )
                                .rotationEffect(.degrees(270))
                        )
                    VStack(alignment: .leading) {
                        Text(badge.badgeName)
                            .font(Font.custom("DynaPuff-Regular", size: 14, relativeTo: .headline))
                        Text("Level: \(level)")
                            .font(Font.custom("Bellefair-Regular", size: 32, relativeTo: .body))
                        Text("Next level: \(badge.getNextLevelText(level: level))")
                            .font(Font.custom("Bellefair-Regular", size: 11, relativeTo: .body))
                        Spacer()
                    }
                    Spacer()
                }
            }
            .padding()
        }
        .popover(isPresented: $showModal, attachmentAnchor: .rect(.bounds)) {
            VStack(alignment: .center, spacing: 15) {
                Image(badge.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 150)
                VStack(spacing: 8) {
                    Text(badge.badgeName)
                        .font(Font.custom("DynaPuff-Regular", size: 24, relativeTo: .headline))
                        .multilineTextAlignment(.center)
                    Text(badge.badgeDescription)
                        .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .body))
                }
            }
            .padding()
            .frame(width: 240)
            .presentationCompactAdaptation(.popover)
        }
        .onTapGesture {
            showModal.toggle()
        }
    }
}
