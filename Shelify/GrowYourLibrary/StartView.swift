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
            Text("Get ready!\nThe writing sprint is about to begin!")
                .foregroundColor(Color.black)
                .multilineTextAlignment(.center)
                .font(Font.custom("DynaPuff-Regular", size: 28, relativeTo: .title))
            Spacer()
            Spacer()
            CountdownTimer(timeRemaining: time, endState: {
                endState()
            }, textSize: 120, timeRemainingAction: {_ in })
            Spacer()
            StretchedButton(text: "Start now", action: { endState() })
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
