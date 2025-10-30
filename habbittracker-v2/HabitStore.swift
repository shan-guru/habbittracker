//
//  HabitStore.swift
//  habbittracker-v2
//
//  Created by Assistant on 30/10/25.
//

import Foundation

final class HabitStore: ObservableObject {
    @Published private(set) var habits: [Habit] = [] {
        didSet { persist() }
    }

    private let storageKey = "habbittracker_v2.habits"
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init() {
        decoder.dateDecodingStrategy = .iso8601
        encoder.dateEncodingStrategy = .iso8601
        load()
    }

    func addHabit(name: String, date: Date) {
        guard !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        let newHabit = Habit(name: name.trimmingCharacters(in: .whitespacesAndNewlines), date: date)
        habits.append(newHabit)
    }

    func removeHabits(at offsets: IndexSet, in filtered: [Habit]) {
        let idsToRemove = offsets.map { filtered[$0].id }
        habits.removeAll { idsToRemove.contains($0.id) }
    }

    func remove(at offsets: IndexSet) {
        habits.remove(atOffsets: offsets)
    }

    func clearAll() {
        habits.removeAll()
    }

    private func persist() {
        do {
            let data = try encoder.encode(habits)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            // In a simple app, we won't propagate the error.
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            let decoded = try decoder.decode([Habit].self, from: data)
            habits = decoded
        } catch {
            habits = []
        }
    }
}

extension HabitStore {
    var habitsGroupedByDay: [(date: Date, items: [Habit])] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: habits) { habit -> Date in
            calendar.startOfDay(for: habit.date)
        }
        return grouped
            .map { ($0.key, $0.value.sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }) }
            .sorted { $0.0 > $1.0 }
    }
}


