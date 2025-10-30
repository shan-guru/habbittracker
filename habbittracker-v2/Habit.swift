//
//  Habit.swift
//  habbittracker-v2
//
//  Created by Assistant on 30/10/25.
//

import Foundation

struct Habit: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var date: Date

    init(id: UUID = UUID(), name: String, date: Date) {
        self.id = id
        self.name = name
        self.date = date
    }
}

extension Habit {
    static let sample: [Habit] = [
        Habit(name: "Read 10 pages", date: Date()),
        Habit(name: "Walk 5k steps", date: Calendar.current.date(byAdding: .day, value: -1, to: Date())!)
    ]
}


