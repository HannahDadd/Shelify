//
//  ContentView.swift
//  Shelify
//
//  Created by Hannah Dadd on 25/04/2026.
//

import SwiftUI

struct ContentView: View {
    @AppStorage(UserDefaultNames.wordsWritten.rawValue) var wordsWritten: Int = 0
    @AppStorage(UserDefaultNames.seenOnboarding.rawValue) var seenOnboarding: Bool = false
    @Environment(\.accessibilityReduceMotion) var reduceMotion
    @StateObject private var navigationManager = NavigationManager<HomePageRoute>()
    @State var path = NavigationPath([
        HomePageRoute.growth
    ])
    
    var body: some View {
        NavigationStack(path: $navigationManager.path) {
            ZStack {
                if !seenOnboarding {
                    OnboardingView()
                } else {
                    if !reduceMotion {
                        GhostView()
                            .accessibilityHidden(true)
                    }
                    MenuBar(growAction: {
                        navigationManager.navigate(to: .growth)
                    })
                    //                    VStack {
                    //                        Text("You've written \(wordsWritten) words")
                    //                            .font(Font.custom("Bellefair-Regular", size: 14, relativeTo: .caption))
                    //                            .multilineTextAlignment(.center)
                    //                            .padding()
                    //                            .background(in: .capsule)
                    //                        Spacer()
                    //                    }
                }
            }
            .onAppear {
                if let data = UserDefaults.standard.data(forKey: UserDefaultNames.stats.rawValue) {
                    if let decoded = try? JSONDecoder().decode([Stat].self, from: data) {
                        // filter stats older than 1 year to keep storage lean
                        guard let threeMonthsAgo = Calendar.current.date(byAdding: .year, value: -1, to: .now) else {
                            return
                        }
                        let encoder = JSONEncoder()
                        let newStats = decoded.filter { $0.date < threeMonthsAgo }
                        if let encoded = try? encoder.encode(newStats) {
                            UserDefaults.standard.set(newStats, forKey: UserDefaultNames.stats.rawValue)
                        }
                    }
                }
            }
            .background {
                ZStack {
                    BackgroundView()
                        .accessibilityHidden(true)
                    LibraryView()
                        .accessibilityHidden(true)
                }
            }
            .navigationDestination(for: HomePageRoute.self) { route in
                switch route {
                case .sprintTwentyMins:
                    SprintStack(time: 1200, action: {
                        navigationManager.pop()
                    })
                case .sprintFortyMins:
                    SprintStack(time: 2400, action: {
                        navigationManager.reset()
                    })
                case .sprintOneHr:
                    SprintStack(time: 3600, action: {
                        navigationManager.reset()
                    })
                case .sprintDebug:
                    SprintStack(time: 5, action: {
                        navigationManager.reset()
                    })
                case .growth:
                    NavView(sprintTapAction: { sprintDuration in
                        switch sprintDuration {
                        case .twentyMins:
                            navigationManager.navigate(to: .sprintTwentyMins)
                        case .fortyMins:
                            navigationManager.navigate(to: .sprintFortyMins)
                        case .oneHr:
                            navigationManager.navigate(to: .sprintOneHr)
                        case .debug:
                            navigationManager.navigate(to: .sprintDebug)
                        }
                    })
                }
            }
        }
    }
}

enum HomePageRoute {
    
    case sprintTwentyMins
    case sprintFortyMins
    case sprintOneHr
    case sprintDebug
    
    case growth
}
