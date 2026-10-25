//
//  NavigationVie.swift
//  Shelfify
//
//  Created by Hannah Dadd on 19/10/2026.
//

import SwiftUI

struct NavView: View {
    var sprintTapAction: (SprintDurations) -> Void
    
    var body: some View {
        TabView {
            GrowthHompage(sprintTapAction: sprintTapAction)
                .tabItem {
                    Label("Grow Library", systemImage: "house.fill")
                }
            GraphForWriter()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.xaxis")
                }
        }
    }
}
