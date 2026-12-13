//
//  DailyStreakPage.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct DailyStreakPage: View {
    @AppStorage(UserDefaultNames.dailyStreak.rawValue) var dailyStreak: Int = 0
    @State private var trimEnd: CGFloat = 0.0
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            Text("\(dailyStreak)")
                .font(.title2.bold())
                .padding(24)
                .overlay(
                    Circle()
                        .trim(from: 0.0, to: trimEnd)
                        .stroke(
                            Color.badgeCircle,
                            style: StrokeStyle(lineWidth: 4, lineCap: .round)
                        )
                        .rotationEffect(.degrees(-90))
                )
                .onAppear {
                    withAnimation(.easeInOut(duration: 1.0)) {
                        trimEnd = 1.0
                    }
                }
            StreakDayView()
            Spacer()
            StretchedButton(text: "Next", action: {
                action()
            })
        }
        .padding()
    }
}
