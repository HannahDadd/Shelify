//
//  StartView.swift
//  Shelfify
//
//  Created by Hannah Dadd on 28/10/2026.
//

import SwiftUI

struct StartView: View {
    let endState: () -> Void
    let cancelAction: () -> Void
    let time: Int
    
    var body: some View {
        VStack(spacing: 8) {
            Spacer()
            Text("Let's get those words written!")
                .foregroundColor(Color.black)
                .multilineTextAlignment(.center)
                .font(Font.custom("DynaPuff-Regular", size: 28, relativeTo: .title))
            Spacer()
            Spacer()
            Text(String(format: "%d:%02d", time / 60, time % 60))
                .foregroundStyle(Color.black)
                .font(Font.custom("DynaPuff-Regular", size: 120))
            Spacer()
            StretchedButton(text: "Start Sprint", action: { endState() })
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            VStack {
                Image("sprint_start")
                    .resizable()
                    .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height, alignment: .bottom)
            }
            .ignoresSafeArea()
        }
    }
}
