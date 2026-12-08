//
//  DailyStreakPage.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct DailyStreakPage: View {
    @State private var trimEnd: CGFloat = 0.0
    @AppStorage(UserDefaultNames.dailyStreak.rawValue) var dailyStreak: Int = 0
    @State var endWordCount: Int = 0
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
                            Color.blue,
                            style: StrokeStyle(lineWidth: 4, lineCap: .round)
                        )
                        // Rotates -90 degrees so the circle starts drawing from the top (12 o'clock)
                        .rotationEffect(.degrees(-90))
                )
                .onAppear {
                    withAnimation(.easeInOut(duration: 1.0)) {
                        trimEnd = 1.0
                    }
                }
            Spacer()
            StretchedButton(text: "Next", action: {
                wordsWritten = wordsWritten + endWordCount
                let stat = Stat(id: UUID().hashValue, wordsWritten: endWordCount, date: Date())
                
                // add statistics
                var statsToAppend: [Stat] = []
                let encoder = JSONEncoder()
                if let data = UserDefaults.standard.data(forKey: UserDefaultNames.stats.rawValue) {
                    if let decoded = try? JSONDecoder().decode([Stat].self, from: data) {
                        statsToAppend.append(contentsOf: decoded)
                    }
                }
                statsToAppend.append(stat)
                if let encoded = try? encoder.encode(statsToAppend) {
                    UserDefaults.standard.set(encoded, forKey: UserDefaultNames.stats.rawValue)
                }
                action()
            })
        }
        .padding()
    }
}
