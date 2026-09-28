//
//  OnboardingView.swift
//  Shelfify
//
//  Created by Hannah Dadd on 28/09/2026.
//

import SwiftUI

struct OnboardingView: View {
    
    var body: some View {
        VStack {
            Spacer()
            HStack {
                Image(.gilly)
                OnboardingText()
            }
            Spacer()
        }
        .ignoresSafeArea()
        .background(Color.black.opacity(0.8))
    }
}
