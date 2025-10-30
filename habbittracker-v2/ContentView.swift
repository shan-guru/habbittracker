//
//  ContentView.swift
//  habbittracker-v2
//
//  Created by Shanmuganathan Gurusamy on 30/10/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var store: HabitStore
    @State private var habitName: String = ""
    @State private var habitDate: Date = Date()

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                // Input form
                VStack(alignment: .leading, spacing: 12) {
                    TextField("Habit name", text: $habitName)
                        .textFieldStyle(.roundedBorder)

                    DatePicker("Date", selection: $habitDate, displayedComponents: .date)

                    Button(action: addHabit) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                            Text("Add Habit")
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(habitName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                .padding()
                .background(.thinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 12))

                // List of habits grouped by day
                if store.habits.isEmpty {
                    ContentUnavailableView("No habits yet", systemImage: "list.bullet", description: Text("Add your first habit above."))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List {
                        ForEach(store.habitsGroupedByDay, id: \ .date) { group in
                            Section(header: Text(group.date, style: .date)) {
                                ForEach(group.items) { habit in
                                    HStack {
                                        Text(habit.name)
                                        Spacer()
                                        Text(habit.date, style: .date)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .onDelete { offsets in
                                    store.removeHabits(at: offsets, in: group.items)
                                }
                            }
                        }
                    }
                }
            }
            .padding()
            .navigationTitle("Habit Tracker")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    if !store.habits.isEmpty {
                        Button("Clear All", role: .destructive) { store.clearAll() }
                    }
                }
            }
        }
    }

    private func addHabit() {
        let trimmed = habitName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        store.addHabit(name: trimmed, date: habitDate)
        habitName = ""
        habitDate = Date()
    }
}

#Preview {
    ContentView()
        .environmentObject(HabitStore())
}
