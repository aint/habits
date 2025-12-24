import Foundation
import SwiftUI

@Observable
class HabitStore {
    var habits: [Habit] = []

    private static func fileURL() throws -> URL {
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return documentsPath.appendingPathComponent("habits.data")
    }

    static func load() async throws -> [Habit] {
        let fileURL = try fileURL()

        // Check if file exists
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return []
        }

        let data = try Data(contentsOf: fileURL)
        let decodedHabits = try JSONDecoder().decode([Habit].self, from: data)
        return decodedHabits
    }

    @discardableResult
    static func save(habits: [Habit]) async throws -> Int {
        let data = try JSONEncoder().encode(habits)
        let outfile = try fileURL()
        try data.write(to: outfile, options: [.atomic, .completeFileProtection])
        return habits.count
    }
}
