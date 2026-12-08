//
//  Badge.swift
//  Shelfify
//
//  Created by Hannah Dadd on 07/12/2026.
//

enum Badge: String {
    
    // Badges
    case twentySprint = "twentySprint"
    case fortySprint = "fortySprint"
    case hourSprint = "hourSprint"
    
    case wordNerd200 = "wordNerd200"
    case wordNerd500 = "wordNerd500"
    case wordNerd1000 = "wordNerd1000"
    case wordNerd10000 = "wordNerd10000"
    case wordNerd20000 = "wordNerd20000"
    case wordNerd50000 = "wordNerd50000"
    
    case streakFreak2 = "streakFreak2"
    case streakFreak7 = "streakFreak7"
    case streakFreak14 = "streakFreak14"
    case streakFreak31 = "streakFreak31"
    case streakFreak100 = "streakFreak100"
    
    case quickWords250 = "quickWords250"
    case quickWords500 = "quickWords500"
    case quickWords1000 = "quickWords1000"
    case quickWords2000 = "quickWords2000"
    case quickWords5000 = "quickWords5000"
    
    case bookGoal = "bookGoal"
    
    func getImageName() -> String {
        switch self {
        case .twentySprint:
            "bolt.fill"
        case .fortySprint:
            "cup.and.heat.waves.fill"
        case .hourSprint:
            "clock.fill"
        case .wordNerd200, .wordNerd500, .wordNerd1000, .wordNerd10000, .wordNerd20000, .wordNerd50000:
            "WordNerd"
        case .streakFreak2, .streakFreak7, .streakFreak14, .streakFreak31, .streakFreak100:
            "StreakFreak"
        case .quickWords250, .quickWords500, .quickWords1000, .quickWords2000, .quickWords5000:
            "QuickWords"
        case .bookGoal:
            "target"
        }
    }
    
    func getTitle() -> String {
        switch self {
        case .twentySprint:
            "20 Minute Sprint"
        case .fortySprint:
            "40 Minute Sprint"
        case .hourSprint:
            "1 Hour Sprint"
        case .wordNerd200:
            "Word Weaver 200"
        case .wordNerd500:
            "Word Weaver 500"
        case .wordNerd1000:
            "Word Weaver 1000"
        case .wordNerd10000:
            "Word Weaver 10,000"
        case .wordNerd20000:
            "Word Weaver 20,000"
        case .wordNerd50000:
            "Word Weaver 50,000"
        case .streakFreak2:
            "Streak Freak 2"
        case .streakFreak7:
            "Streak Freak 7"
        case .streakFreak14:
            "Streak Freak 14"
        case .streakFreak31:
            "Streak Freak 31"
        case .streakFreak100:
            "Streak Freak 100"
        case .quickWords250:
            "Quick Words 250"
        case .quickWords500:
            "Quick Words 500"
        case .quickWords1000:
            "Quick Words 1000"
        case .quickWords2000:
            "Quick Words 2000"
        case .quickWords5000:
            "Quick Words 5000"
        case .bookGoal:
            "Hit your book's target word count"
        }
    }
    
    func getText() -> String {
        switch self {
        case .twentySprint:
            "20 minute"
        case .fortySprint:
            "40 minute"
        case .hourSprint:
            "1 hour"
        case .wordNerd200:
            "Write 200 words in total in the app"
        case .wordNerd500:
            "Write 500 words in total in the app"
        case .wordNerd1000:
            "Write 1000 words in total in the app"
        case .wordNerd10000:
            "Write 10,000 words in total in the app"
        case .wordNerd20000:
            "Write 20,000 words in total in the app"
        case .wordNerd50000:
            "Write 50,000 words in total in the app"
        case .streakFreak2:
            "Get a 2 day streak"
        case .streakFreak7:
            "Get a 7 day streak"
        case .streakFreak14:
            "Get a 14 day streak"
        case .streakFreak31:
            "Get a 31 day streak"
        case .streakFreak100:
            "Get a 100 day streak"
        case .quickWords250:
            "Write 250 words in a sprint"
        case .quickWords500:
            "Write 500 words in a sprint"
        case .quickWords1000:
            "Write 1000 words in a sprint"
        case .quickWords2000:
            "Write 2000 words in a sprint"
        case .quickWords5000:
            "Write 5000 words in a sprint"
        case .bookGoal:
            "Hit your book's target word count"
        }
    }
    
    func getCompleteText() -> String {
        switch self {
        case .twentySprint:
            "completed a 20 minute sprint"
        case .fortySprint:
            "completed a 40 minute sprint"
        case .hourSprint:
            "completed a 1 hour sprint"
        case .wordNerd200:
            "wrote 200 words in the app"
        case .wordNerd500:
            "wrote 500 words in the app"
        case .wordNerd1000:
            "wrote 1000 words in the app"
        case .wordNerd10000:
            "wrote 10,000 words in the app"
        case .wordNerd20000:
            "wrote 20,000 words in the app"
        case .wordNerd50000:
            "wrote 50,000 words in the app"
        case .streakFreak2:
            "got a 2 day streak"
        case .streakFreak7:
            "got a 7 day streak"
        case .streakFreak14:
            "got a 14 day streak"
        case .streakFreak31:
            "got a 31 day streak"
        case .streakFreak100:
            "got a 100 day streak"
        case .quickWords250:
            "wrote 250 words in a sprint"
        case .quickWords500:
            "wrote 500 words in a sprint"
        case .quickWords1000:
            "wrote 1000 words in a sprint"
        case .quickWords2000:
            "wrote 2000 words in a sprint"
        case .quickWords5000:
            "wrote 5000 words in a sprint"
        case .bookGoal:
            "hit your book's target word count"
        }
    }
}
