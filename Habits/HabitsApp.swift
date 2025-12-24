//
//  HabitsApp.swift
//  Habits
//
//  Created by Oleksandr T on 10.09.2022.
//

import SwiftUI

@main
struct HabitsApp: App {
    @State private var store = HabitStore()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                HabitsView(habits: $store.habits) {
                    Task {
                        do {
                            try await HabitStore.save(habits: store.habits)
                        } catch {
                            print("Error saving habits: \(error.localizedDescription)")
                        }
                    }
                }
            }
            .task {
                do {
                    store.habits = try await HabitStore.load()
                } catch {
                    print("Error loading habits: \(error.localizedDescription)")
                    // Initialize with empty array if loading fails
                    store.habits = []
                }
            }
        }
    }
}
