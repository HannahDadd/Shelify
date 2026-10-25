//
//  MenuBar.swift
//  Shelify
//
//  Created by Hannah Dadd on 01/05/2026.
//

import SwiftUI

struct MenuBar: View {
    @State var showSettingsSheet = false
    @State private var showButtons: Bool = false
    @State private var stats: [Stat] = []
    
    let growAction: () -> Void
    
    var body: some View {
        VStack() {
            Spacer()
            HStack {
                StretchedButton(text: "Grow your Library", action: { growAction() })
                    .padding()
                Spacer()
            }
        }
        .onAppear {
            if let data = UserDefaults.standard.data(forKey: UserDefaultNames.stats.rawValue) {
                if let decoded = try? JSONDecoder().decode([Stat].self, from: data) {
                    stats = decoded
                }
            }
        }
        .sheet(isPresented: $showSettingsSheet, content: {
            SettingsView()
        })
    }
}
