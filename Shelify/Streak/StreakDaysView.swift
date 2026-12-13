//
//  StreakDaysView.swift
//  Shelfify
//
//  Created by Hannah Dadd on 09/12/2026.
//

import SwiftUI

struct StreakDayView: View {
    @AppStorage(UserDefaultNames.dailyStreak.rawValue) private var streakCount = 0
    @AppStorage(UserDefaultNames.lastActivityDate.rawValue) private var lastActivityTimestamp: Double = 0
    
    var body: some View {
        HStack {
            Spacer()
            StreakDay(dayInitial: "M", dayComplete: isDayLit(offset: 0, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
            StreakDay(dayInitial: "T", dayComplete: isDayLit(offset: 1, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
            StreakDay(dayInitial: "W", dayComplete: isDayLit(offset: 2, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
            StreakDay(dayInitial: "T", dayComplete: isDayLit(offset: 3, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
            StreakDay(dayInitial: "F", dayComplete: isDayLit(offset: 4, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
            StreakDay(dayInitial: "S", dayComplete: isDayLit(offset: 5, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
            StreakDay(dayInitial: "S", dayComplete: isDayLit(offset: 6, streakCount: streakCount, lastActivityTimestamp: lastActivityTimestamp))
            Spacer()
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
