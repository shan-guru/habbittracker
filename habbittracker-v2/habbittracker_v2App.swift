//
//  habbittracker_v2App.swift
//  habbittracker-v2
//
//  Created by Shanmuganathan Gurusamy on 30/10/25.
//

import SwiftUI

@main
struct habbittracker_v2App: App {
    @StateObject private var store = HabitStore()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
