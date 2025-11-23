//
//  DataManager.swift
//  Meditaciones IA
//
//  Created by Claude on 2025-11-23.
//

import Foundation
import SwiftUI

@MainActor
class DataManager: ObservableObject {
    @Published var userProgress: UserProgress

    private let saveKey = "UserProgress"

    init() {
        // Load saved progress
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode(UserProgress.self, from: data) {
            userProgress = decoded
        } else {
            userProgress = UserProgress()
        }
    }

    func addSession(_ session: MeditationSession) {
        userProgress.addSession(session)
        save()
    }

    func save() {
        if let encoded = try? JSONEncoder().encode(userProgress) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }

    var totalSessions: Int {
        userProgress.totalSessions
    }

    var totalMinutes: Double {
        userProgress.totalMinutes
    }

    var currentStreak: Int {
        userProgress.currentStreak
    }

    var recentSessions: [MeditationSession] {
        Array(userProgress.sessionHistory.suffix(10).reversed())
    }

    func sessionsThisWeek() -> [MeditationSession] {
        let calendar = Calendar.current
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date()) ?? Date()
        return userProgress.sessionHistory.filter { $0.date >= weekAgo }
    }

    func averageSessionDuration() -> Double {
        guard !userProgress.sessionHistory.isEmpty else { return 0 }
        let total = userProgress.sessionHistory.reduce(0.0) { $0 + $1.duration }
        return total / Double(userProgress.sessionHistory.count) / 60.0
    }
}
