//
//  BadgeTab.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct BadgeTab: View {
    @AppStorage(UserDefaultNames.twentySprintLevel.rawValue) var twentySprintLevel: Int = 0
    @AppStorage(UserDefaultNames.fortySprintLevel.rawValue) var fortySprintLevel: Int = 0
    @AppStorage(UserDefaultNames.hourSprintLevel.rawValue) var hourSprintLevel: Int = 0
    @AppStorage(UserDefaultNames.wordNerdLevel.rawValue) var wordNerdLevel: Int = 0
    @AppStorage(UserDefaultNames.streakFreakLevel.rawValue) var streakFreakLevel: Int = 0
    @AppStorage(UserDefaultNames.quickWordsLevel.rawValue) var quickWordsLevel: Int = 0
    @AppStorage(UserDefaultNames.editFanaticLevel.rawValue) var editFanaticLevel: Int = 0
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                Text("Your Achievements")
                    .font(Font.custom("DynaPuff-Regular", size: 24, relativeTo: .headline))
                    .multilineTextAlignment(.center)
                BadgeSmall(badge: TwentySprintBadge(), level: twentySprintLevel)
                BadgeSmall(badge: FortySprintBadge(), level: fortySprintLevel)
                BadgeSmall(badge: HourSprintBadge(), level: hourSprintLevel)
                BadgeSmall(badge: WordWeaverBadge(), level: wordNerdLevel)
                BadgeSmall(badge: QuickWordsBadge(), level: quickWordsLevel)
                BadgeSmall(badge: StreakFreakBadge(), level: streakFreakLevel)
                BadgeSmall(badge: EditSprintBadge(), level: editFanaticLevel)
            }
            .listStyle(.insetGrouped)
            .navigationSplitViewStyle(.prominentDetail)
        }
    }
}
