//
//  BadgeTab.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

import SwiftUI

struct BadgeTab: View {
    @AppStorage(UserDefaultNames.twentySprintLevel.rawValue) var twentySprintLevel: Int = 1
    @AppStorage(UserDefaultNames.fortySprintLevel.rawValue) var fortySprintLevel: Int = 0
    @AppStorage(UserDefaultNames.hourSprintLevel.rawValue) var hourSprintLevel: Int = 4
    @AppStorage(UserDefaultNames.wordNerdLevel.rawValue) var wordNerdLevel: Int = 2
    @AppStorage(UserDefaultNames.streakFreakLevel.rawValue) var streakFreakLevel: Int = 0
    @AppStorage(UserDefaultNames.quickWordsLevel.rawValue) var quickWordsLevel: Int = 10
    @AppStorage(UserDefaultNames.editFanaticLevel.rawValue) var editFanaticLevel: Int = 0
    @AppStorage(UserDefaultNames.statsGeekLevel.rawValue) var statsGeekLevel: Int = 0
    @AppStorage(UserDefaultNames.growerLevel.rawValue) var growerLevel: Int = 0
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                Text("Your Badges")
                    .font(Font.custom("DynaPuff-Regular", size: 24, relativeTo: .headline))
                    .multilineTextAlignment(.center)
                Text("Grow your badge collection as you grow your manuscript.")
                    .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .title3))
                    .multilineTextAlignment(.center)
                BadgeSmall(badge: WordWeaverBadge(), level: wordNerdLevel)
                BadgeSmall(badge: QuickWordsBadge(), level: quickWordsLevel)
                BadgeSmall(badge: StreakFreakBadge(), level: streakFreakLevel)
                BadgeSmall(badge: GrowBadge(), level: growerLevel)
                BadgeSmall(badge: EditSprintBadge(), level: editFanaticLevel)
                BadgeSmall(badge: TwentySprintBadge(), level: twentySprintLevel)
                BadgeSmall(badge: FortySprintBadge(), level: fortySprintLevel)
                BadgeSmall(badge: HourSprintBadge(), level: hourSprintLevel)
                BadgeSmall(badge: StatsGeekBadge(), level: statsGeekLevel)
            }
            .listStyle(.insetGrouped)
            .navigationSplitViewStyle(.prominentDetail)
        }
    }
}
