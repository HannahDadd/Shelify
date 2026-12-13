//
//  BadgeUnlockedPage.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct UnlockedBadge: Identifiable {
    let id = UUID()
    let badge: BadgeType
    let level: Int
}

struct BadgeUnlockedPage: View {
    @AppStorage(UserDefaultNames.twentySprintLevel.rawValue) var twentySprintLevel: Int = 0
    @AppStorage(UserDefaultNames.fortySprintLevel.rawValue) var fortySprintLevel: Int = 0
    @AppStorage(UserDefaultNames.hourSprintLevel.rawValue) var hourSprintLevel: Int = 0
    @AppStorage(UserDefaultNames.wordNerdLevel.rawValue) var wordNerdLevel: Int = 0
    @AppStorage(UserDefaultNames.streakFreakLevel.rawValue) var streakFreakLevel: Int = 0
    @AppStorage(UserDefaultNames.quickWordsLevel.rawValue) var quickWordsLevel: Int = 0
    @AppStorage(UserDefaultNames.editFanaticLevel.rawValue) var editFanaticLevel: Int = 0
    @AppStorage(UserDefaultNames.statsGeekLevel.rawValue) var statsGeekLevel: Int = 0
    @AppStorage(UserDefaultNames.growerLevel.rawValue) var growerLevel: Int = 0
    
    @AppStorage(UserDefaultNames.twentySprintsNo.rawValue) var twentySprintsNo: Int = 0
    @AppStorage(UserDefaultNames.fortySprintsNo.rawValue) var fortySprintsNo: Int = 0
    @AppStorage(UserDefaultNames.hourSprintsNo.rawValue) var hourSprintsNo: Int = 0
    
    @State var badges: [UnlockedBadge] = []
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 30) {
            Text("Achievement!")
                .font(Font.custom("DynaPuff-Regular", size: 34, relativeTo: .title))
                .padding(.bottom, 16)
            Spacer()
            if badges.count == 1 {
                BadgeLarge(badge: badges[0].badge, level: badges[0].level)
            } else {
                ScrollView {
                    VStack {
                        ForEach(badges) { unlocked in
                            BadgeSmall(badge: unlocked.badge, level: unlocked.level)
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
        .onAppear {
            // Sprint badges
            if changeWordCount > 249 && !quickWords250 {
                quickWords250 = true
                badgesEarnt.append(Badge.quickWords250)
            }
            if changeWordCount > 499 && !quickWords500 {
                quickWords500 = true
                badgesEarnt.append(Badge.quickWords500)
            }
            if changeWordCount > 999 && !quickWords1000 {
                quickWords1000 = true
                badgesEarnt.append(Badge.quickWords1000)
            }
            if changeWordCount > 1999 && !quickWords2000 {
                quickWords2000 = true
                badgesEarnt.append(Badge.quickWords2000)
            }
            if changeWordCount > 4999 && !quickWords5000 {
                quickWords5000 = true
                badgesEarnt.append(Badge.quickWords5000)
            }
            
            // Streak badges
            if streakCount > 1 && !streakFreak2 {
                streakFreak2 = true
                badgesEarnt.append(Badge.streakFreak2)
            }
            if streakCount > 6 && !streakFreak7 {
                streakFreak7 = true
                badgesEarnt.append(Badge.streakFreak7)
            }
            if streakCount > 13 && !streakFreak14 {
                streakFreak14 = true
                badgesEarnt.append(Badge.streakFreak14)
            }
            if streakCount > 30 && !streakFreak31 {
                streakFreak31 = true
                badgesEarnt.append(Badge.streakFreak31)
            }
            if streakCount > 99 && !streakFreak100 {
                streakFreak100 = true
                badgesEarnt.append(Badge.streakFreak100)
            }
            
            // Word badges
            if tally > 199 && !wordNerd200 {
                wordNerd200 = true
                badgesEarnt.append(Badge.wordNerd200)
            }
            if tally > 499 && !wordNerd500 {
                wordNerd500 = true
                badgesEarnt.append(Badge.wordNerd500)
            }
            if tally > 999 && !wordNerd1000 {
                wordNerd1000 = true
                badgesEarnt.append(Badge.wordNerd1000)
            }
            if tally > 9999 && !wordNerd10000 {
                wordNerd10000 = true
                badgesEarnt.append(Badge.wordNerd10000)
            }
            if tally > 19999 && !wordNerd20000 {
                wordNerd20000 = true
                badgesEarnt.append(Badge.wordNerd20000)
            }
            if tally > 49999 && !wordNerd50000 {
                wordNerd50000 = true
                badgesEarnt.append(Badge.wordNerd50000)
            }
            
            sprintState = .showResults
        }
    }
}
