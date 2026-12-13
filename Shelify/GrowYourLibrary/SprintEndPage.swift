//
//  SprintEndPage.swift
//  Get It Write
//
//  Created by Hannah Dadd on 14/02/2026.
//

import SwiftUI

struct SprintEndPage: View {
    @AppStorage(UserDefaultNames.wordsWritten.rawValue) var wordsWritten: Int = 0
    @AppStorage(UserDefaultNames.dailyStreak.rawValue) private var dailyStreak = 0
    @AppStorage(UserDefaultNames.lastActivityDate.rawValue) private var lastActivityTimestamp: Double = 0
    
    @AppStorage(UserDefaultNames.hourSprintsNo.rawValue) private var hourSprintsNo = 0
    @AppStorage(UserDefaultNames.twentySprintsNo.rawValue) private var twentySprintsNo = 0
    @AppStorage(UserDefaultNames.fortySprintsNo.rawValue) private var fortySprintsNo = 0
    @AppStorage(UserDefaultNames.statsNo.rawValue) private var statsNo = 0
    
    @State var endWordCount: Int = 0
    let action: () -> Void
    let minutes: Int
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Sprint Finished!")
                .font(Font.custom("DynaPuff-Regular", size: 34, relativeTo: .title))
                .padding(.bottom, 16)
            NumberSection(text: "How many words did you write?", response: $endWordCount)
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
                
                // Increase streak
                completeDailyTask()
                statsNo+=1
                
                // Sprint badges
                if minutes == 20 {
                    twentySprintsNo+=1
                } else if minutes == 40 {
                    fortySprintsNo+=1
                } else {
                    hourSprintsNo+=1
                }
            })
        }
        .padding()
    }
    
    func completeDailyTask() {
        let lastDate = lastActivityTimestamp == 0 ? nil : Date(timeIntervalSince1970: lastActivityTimestamp)
        
        let result = updateStreak(
            lastDate: lastDate,
            streak: dailyStreak
        )
        
        dailyStreak = result.0
        lastActivityTimestamp = result.1.timeIntervalSince1970
    }
    
    func updateStreak(lastDate: Date?, currentDate: Date = Date(), streak: Int) -> (Int, Date) {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .current
        
        let today = calendar.startOfDay(for: currentDate)
        
        guard let lastDate = lastDate else {
            return (1, today)
        }
        
        let lastDay = calendar.startOfDay(for: lastDate)
        
        if today == lastDay {
            return (streak, lastDate)
        }
        
        let daysBetween = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0
        
        switch daysBetween {
        case 1:
            return (streak + 1, today)
        case let x where x > 1:
            return (1, today)
        default:
            return (streak, lastDate)
        }
    }
}
