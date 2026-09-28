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
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 60)
                OnboardingText()
            }
            Spacer()
        }
    }
}
