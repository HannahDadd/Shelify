//
//  NavigationVie.swift
//  Shelfify
//
//  Created by Hannah Dadd on 19/10/2026.
//

import SwiftUI

struct NavView: View {
    var sprintTapAction: (SprintDurations) -> Void
    @State private var stats: [Stat] = []
    
    var body: some View {
        TabView {
            GrowthHompage(sprintTapAction: sprintTapAction)
                .tabItem {
                    Label("Grow Library", systemImage: "house.fill")
                }
            if stats.count > 2 {
                GraphForWriter()
                    .tabItem {
                        Label("Stats", systemImage: "chart.bar.xaxis")
                    }
            }
        }
        .onAppear {
            if let data = UserDefaults.standard.data(forKey: UserDefaultNames.stats.rawValue) {
                if let decoded = try? JSONDecoder().decode([Stat].self, from: data) {
                    stats = decoded
                }
            }
        }
    }
}
