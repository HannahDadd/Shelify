//
//  BadgeType.swift
//  Shelfify
//
//  Created by Hannah Dadd on 08/12/2026.
//

protocol BadgeType {
    var levels : [Int: Int] { get }
    var imageName : String { get }
//    var levelText : [Int: String] { get set }
}

struct WordWeaverBadge: BadgeType {
    let imageName: String = "WordWeaver"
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
}

struct QuickWordsBadge: BadgeType {
    let imageName: String = "QuickWords"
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
}

struct StreakFreakBadge: BadgeType {
    let imageName: String = "StreakFreak"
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
}

struct TwentySprintBadge: BadgeType {
    let imageName: String = "20min"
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
}

struct FortySprintBadge: BadgeType {
    let imageName: String = "40min"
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
}

struct HourSprintBadge: BadgeType {
    let imageName: String = "1hr"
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
}

struct EditSprintBadge: BadgeType {
    let imageName: String = "EditFanatic"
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
}

