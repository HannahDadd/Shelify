//
//  SprintBadge.swift
//  Get It Write
//
//  Created by Hannah Dadd on 16/02/2026.
//

import SwiftUI

struct SprintBadge: View {
    @AppStorage var achevied: Bool
    let badge: Badge
    let width: CGFloat
    
    init(badge: Badge, width: CGFloat) {
        self.width = width
        self.badge = badge
        _achevied = AppStorage(wrappedValue: false, badge.rawValue)
    }
    
    var body: some View {
        VStack {
            Spacer()
            Image(systemName: badge.getImageName())
                .imageScale(.medium)
                .foregroundColor(.white)
                .padding(10)
                .background(achevied ? Color.clear : Color.gray)
                .clipShape(Circle())
            Spacer()
            VStack(alignment: .leading) {
                Text(badge.getTitle())
                    .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .body))
                Text(badge.getText())
                    .font(Font.custom("Bellefair-Regular", size: 11, relativeTo: .body))
            }
        }
        .padding()
        .frame(width: width, height: 150)
        .background(.white)
        .cornerRadius(8)
    }
}
