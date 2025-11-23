//
//  MeditationSession.swift
//  Meditaciones IA
//
//  Created by Claude on 2025-11-23.
//

import Foundation
import SwiftUI

struct MeditationSession: Identifiable, Codable {
    var id = UUID()
    var date: Date
    var duration: TimeInterval // in seconds
    var type: MeditationType
    var completed: Bool
    var notes: String?
    var aiSuggestion: String?

    enum MeditationType: String, Codable, CaseIterable {
        case breathing = "breathing"
        case mindfulness = "mindfulness"
        case body_scan = "body_scan"
        case loving_kindness = "loving_kindness"
        case visualization = "visualization"
        case guided = "guided"

        var icon: String {
            switch self {
            case .breathing: return "wind"
            case .mindfulness: return "brain.head.profile"
            case .body_scan: return "figure.walk"
            case .loving_kindness: return "heart.fill"
            case .visualization: return "eye.fill"
            case .guided: return "headphones"
            }
        }

        var color: Color {
            switch self {
            case .breathing: return .cyan
            case .mindfulness: return .purple
            case .body_scan: return .green
            case .loving_kindness: return .pink
            case .visualization: return .blue
            case .guided: return .orange
            }
        }
    }
}

struct UserProgress: Codable {
    var totalSessions: Int = 0
    var totalMinutes: Double = 0
    var currentStreak: Int = 0
    var longestStreak: Int = 0
    var sessionHistory: [MeditationSession] = []
    var achievements: [Achievement] = []
    var lastSessionDate: Date?

    struct Achievement: Identifiable, Codable {
        var id = UUID()
        var title: String
        var description: String
        var dateEarned: Date
        var icon: String
    }

    mutating func addSession(_ session: MeditationSession) {
        sessionHistory.append(session)
        totalSessions += 1
        totalMinutes += session.duration / 60.0
        updateStreak()
        checkAchievements()
    }

    private mutating func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        guard let lastDate = lastSessionDate else {
            currentStreak = 1
            lastSessionDate = Date()
            return
        }

        let lastDay = calendar.startOfDay(for: lastDate)
        let daysDifference = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0

        if daysDifference == 0 {
            // Same day, no change
            return
        } else if daysDifference == 1 {
            // Consecutive day
            currentStreak += 1
        } else {
            // Streak broken
            currentStreak = 1
        }

        lastSessionDate = Date()
        longestStreak = max(longestStreak, currentStreak)
    }

    private mutating func checkAchievements() {
        // First meditation
        if totalSessions == 1 && !achievements.contains(where: { $0.title == "first_session" }) {
            achievements.append(Achievement(
                title: "first_session",
                description: "first_session_desc",
                dateEarned: Date(),
                icon: "star.fill"
            ))
        }

        // 7 day streak
        if currentStreak >= 7 && !achievements.contains(where: { $0.title == "week_streak" }) {
            achievements.append(Achievement(
                title: "week_streak",
                description: "week_streak_desc",
                dateEarned: Date(),
                icon: "flame.fill"
            ))
        }

        // 10 sessions
        if totalSessions >= 10 && !achievements.contains(where: { $0.title == "ten_sessions" }) {
            achievements.append(Achievement(
                title: "ten_sessions",
                description: "ten_sessions_desc",
                dateEarned: Date(),
                icon: "10.circle.fill"
            ))
        }

        // 1 hour total
        if totalMinutes >= 60 && !achievements.contains(where: { $0.title == "hour_master" }) {
            achievements.append(Achievement(
                title: "hour_master",
                description: "hour_master_desc",
                dateEarned: Date(),
                icon: "clock.fill"
            ))
        }
    }
}
