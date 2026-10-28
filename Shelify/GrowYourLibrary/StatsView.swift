//
//  StatsView.swift
//  Shelfify
//
//  Created by Hannah Dadd on 28/10/2026.
//

import SwiftUI

struct SprintStatsPage: View {
    @State private var dayNumbs: [Int] = []
    @State private var stats: [Stat] = []
    @State private var dayValues: [Int: Int] = [:]
    @AppStorage(UserDefaultNames.wordsWritten.rawValue) var wordsWritten: Int = 0
    @State var endWordCount: Int = 0
    let action: () -> Void
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                Text("Sprint Finished!")
                    .font(Font.custom("DynaPuff-Regular", size: 34, relativeTo: .title))
                    .padding(.bottom, 16)
                Spacer()
                StretchedButton(text: "Finish", action: {
                    action()
                })
            }
            .padding()
        }
    }
}
