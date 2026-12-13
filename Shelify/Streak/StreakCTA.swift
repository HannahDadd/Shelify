//
//  StreakCTA.swift
//  Get It Write
//
//  Created by Hannah Dadd on 23/01/2026.
//

import SwiftUI

struct StreakCTA: View {
    @AppStorage(UserDefaultNames.dailyStreak.rawValue) private var streakCount = 0
    @AppStorage(UserDefaultNames.lastActivityDate.rawValue) private var lastActivityTimestamp: Double = 0
    
    var body: some View {
        VStack(spacing: 24) {
            HStack {
                Spacer()
                Text("\(streakCount)")
                    .font(Font.custom("AbrilFatface-Regular", size: 54))
                    .padding()
                Spacer()
                Text("day\nwriting\nstreak")
                    .font(Font.custom("Bellefair-Regular", size: 26))
                Spacer()
            }
            HStack {
                StreakDay(dayInitial: "M", dayComplete: isDayLit(offset: 0, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
                StreakDay(dayInitial: "T", dayComplete: isDayLit(offset: 1, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
                StreakDay(dayInitial: "W", dayComplete: isDayLit(offset: 2, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
                StreakDay(dayInitial: "T", dayComplete: isDayLit(offset: 3, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
                StreakDay(dayInitial: "F", dayComplete: isDayLit(offset: 4, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
                StreakDay(dayInitial: "S", dayComplete: isDayLit(offset: 5, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
                StreakDay(dayInitial: "S", dayComplete: isDayLit(offset: 6, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
            }
        }
    }
    
    func isDayLit(offset: Int, streakCount: Int, lastActivityTimestamp: Double) -> Bool {
        if streakCount == 0 {
            return false
        }
        let calendar = Calendar.current
        let endDate = calendar.startOfDay(for: Date.init(timeIntervalSince1970: lastActivityTimestamp))
        let startDate = calendar.date(byAdding: .day, value: (streakCount * -1), to: endDate)!
        let today = calendar.startOfDay(for: Date())
        let weekStart = calendar.dateInterval(of: .weekOfYear, for: today)!.start
        
        let day = calendar.date(byAdding: .day, value: offset, to: weekStart)!
        
        let isCompleted = day >= startDate && day <= endDate
        
        return isCompleted
    }

}
