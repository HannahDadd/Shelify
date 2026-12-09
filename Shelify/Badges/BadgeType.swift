//
//  BadgeType.swift
//  Shelfify
//
//  Created by Hannah Dadd on 08/12/2026.
//

protocol BadgeType {
    var levels : [Int: Int] { get }
    var imageName : String { get }
    var badgeName : String { get }
    
    func getCurrentLevelText(level: Int) -> String
    func getNextLevelText(level: Int) -> String
}

struct WordWeaverBadge: BadgeType {
    let imageName: String = "WordWeaver"
    let badgeName: String = "Word Weaver"
    var levels: [Int : Int] = [
        0: 0,
        1: 200,
        2: 500,
        3: 1000,
        4: 10000,
        5: 20000,
        6: 50000,
        7: 75000,
        8: 100000,
        9: 120000,
        10: 200000
    ]
    
    func getCurrentLevelText(level: Int) -> String {
        return "You acheived \(level) by writing \(String(describing: levels[level])) words in the app."
    }
    
    func getNextLevelText(level: Int) -> String {
        return "You can acheive \(level + 1) by writing \(String(describing: levels[level+1])) words in the app."
    }
}

struct QuickWordsBadge: BadgeType {
    let imageName: String = "QuickWords"
    let badgeName: String = "Quick Words"
    var levels: [Int : Int] = [
        0: 0,
        1: 200,
        2: 500,
        3: 1000,
        4: 2000,
        5: 3500,
        6: 4000,
        7: 5000,
        8: 7000,
        9: 8000,
        10: 10000
    ]
    
    func getCurrentLevelText(level: Int) -> String {
        return "You acheived \(level) by writing \(String(describing: levels[level])) words in one sprint."
    }
    
    func getNextLevelText(level: Int) -> String {
        return "You can acheive \(level + 1) by writing \(String(describing: levels[level+1])) words in one sprint."
    }
}

struct StreakFreakBadge: BadgeType {
    let imageName: String = "StreakFreak"
    let badgeName: String = "Streak Freak"
    var levels: [Int : Int] = [
        0: 0,
        1: 2,
        2: 7,
        3: 14,
        4: 30,
        5: 60,
        6: 100,
        7: 200,
        8: 300,
        9: 365,
        10: 730
    ]
    
    func getCurrentLevelText(level: Int) -> String {
        return "You acheived \(level) by getting \(String(describing: levels[level])) streak."
    }
    
    func getNextLevelText(level: Int) -> String {
        return "You can acheive \(level + 1) by getting \(String(describing: levels[level+1])) streak."
    }
}

struct TwentySprintBadge: BadgeType {
    let imageName: String = "20min"
    let badgeName: String = "Speedy Sprinter"
    var levels: [Int : Int] = [
        0: 0,
        1: 1,
        2: 5,
        3: 10,
        4: 15,
        5: 20,
        6: 50,
        7: 60,
        8: 70,
        9: 90,
        10: 100
    ]
    
    func getCurrentLevelText(level: Int) -> String {
        return "You acheived \(level) by completing \(String(describing: levels[level])) 20 minute writing sprints."
    }
    
    func getNextLevelText(level: Int) -> String {
        return "You can acheive \(level + 1) by completing \(String(describing: levels[level+1])) 20 minute writing sprints."
    }
}

struct FortySprintBadge: BadgeType {
    let imageName: String = "40min"
    let badgeName: String = "Medium Sprinter"
    var levels: [Int : Int] = [
        0: 0,
        1: 1,
        2: 5,
        3: 10,
        4: 15,
        5: 20,
        6: 50,
        7: 60,
        8: 70,
        9: 90,
        10: 100
    ]
    
    func getCurrentLevelText(level: Int) -> String {
        return "You acheived \(level) by completing \(String(describing: levels[level])) 40 minute writing sprints."
    }
    
    func getNextLevelText(level: Int) -> String {
        return "You can acheive \(level + 1) by completing \(String(describing: levels[level+1])) 40 minute writing sprints."
    }
}

struct HourSprintBadge: BadgeType {
    let imageName: String = "1hr"
    let badgeName: String = "Longest Sprinter"
    var levels: [Int : Int] = [
        0: 0,
        1: 1,
        2: 5,
        3: 10,
        4: 15,
        5: 20,
        6: 50,
        7: 60,
        8: 70,
        9: 90,
        10: 100
    ]
    
    func getCurrentLevelText(level: Int) -> String {
        return "You acheived \(level) by completing \(String(describing: levels[level])) 1 hour writing sprints."
    }
    
    func getNextLevelText(level: Int) -> String {
        return "You can acheive \(level + 1) by completing \(String(describing: levels[level+1])) 1 hour writing sprints."
    }
}

struct EditSprintBadge: BadgeType {
    let imageName: String = "EditFanatic"
    let badgeName: String = "Edit Fanatic"
    var levels: [Int : Int] = [
        0: 0,
        1: 1,
        2: 5,
        3: 10,
        4: 15,
        5: 20,
        6: 50,
        7: 60,
        8: 70,
        9: 90,
        10: 100
    ]
    
    func getCurrentLevelText(level: Int) -> String {
        return "You acheived \(level) by completing \(String(describing: levels[level])) editing sprints."
    }
    
    func getNextLevelText(level: Int) -> String {
        return "You can acheive \(level + 1) by completing \(String(describing: levels[level+1])) editing sprints."
    }
}

