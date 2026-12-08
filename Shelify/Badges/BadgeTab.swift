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
                BadgeSmall(badgeImage: <#T##String#>, badgeTitle: <#T##String#>, badgeText: <#T##String#>)
            }
            .listStyle(.insetGrouped)
            .navigationSplitViewStyle(.prominentDetail)
        }
    }
}
