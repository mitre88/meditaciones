//
//  AIService.swift
//  Meditaciones IA
//
//  Created by Claude on 2025-11-23.
//

import Foundation
import SwiftUI

@MainActor
class AIService: ObservableObject {
    @Published var currentSuggestion: String = ""
    @Published var isLoading = false

    // Simulated AI suggestions based on meditation history
    // In a real implementation, this would use Apple Intelligence APIs
    func generatePersonalizedSuggestion(for type: MeditationSession.MeditationType, history: [MeditationSession]) async -> String {
        isLoading = true

        // Simulate API call delay
        try? await Task.sleep(nanoseconds: 1_000_000_000)

        let suggestions = getSuggestionsForType(type, history: history)
        let suggestion = suggestions.randomElement() ?? "Take a moment to focus on your breath."

        isLoading = false
        currentSuggestion = suggestion
        return suggestion
    }

    private func getSuggestionsForType(_ type: MeditationSession.MeditationType, history: [MeditationSession]) -> [String] {
        let sessionCount = history.filter { $0.type == type }.count
        let isExperienced = sessionCount > 5

        switch type {
        case .breathing:
            return isExperienced ? [
                "ai_breathing_advanced_1",
                "ai_breathing_advanced_2",
                "ai_breathing_advanced_3"
            ] : [
                "ai_breathing_beginner_1",
                "ai_breathing_beginner_2",
                "ai_breathing_beginner_3"
            ]

        case .mindfulness:
            return isExperienced ? [
                "ai_mindfulness_advanced_1",
                "ai_mindfulness_advanced_2",
                "ai_mindfulness_advanced_3"
            ] : [
                "ai_mindfulness_beginner_1",
                "ai_mindfulness_beginner_2",
                "ai_mindfulness_beginner_3"
            ]

        case .body_scan:
            return isExperienced ? [
                "ai_bodyscan_advanced_1",
                "ai_bodyscan_advanced_2",
                "ai_bodyscan_advanced_3"
            ] : [
                "ai_bodyscan_beginner_1",
                "ai_bodyscan_beginner_2",
                "ai_bodyscan_beginner_3"
            ]

        case .loving_kindness:
            return isExperienced ? [
                "ai_lovingkindness_advanced_1",
                "ai_lovingkindness_advanced_2",
                "ai_lovingkindness_advanced_3"
            ] : [
                "ai_lovingkindness_beginner_1",
                "ai_lovingkindness_beginner_2",
                "ai_lovingkindness_beginner_3"
            ]

        case .visualization:
            return isExperienced ? [
                "ai_visualization_advanced_1",
                "ai_visualization_advanced_2",
                "ai_visualization_advanced_3"
            ] : [
                "ai_visualization_beginner_1",
                "ai_visualization_beginner_2",
                "ai_visualization_beginner_3"
            ]

        case .guided:
            return isExperienced ? [
                "ai_guided_advanced_1",
                "ai_guided_advanced_2",
                "ai_guided_advanced_3"
            ] : [
                "ai_guided_beginner_1",
                "ai_guided_beginner_2",
                "ai_guided_beginner_3"
            ]
        }
    }

    func getMotivationalMessage(streak: Int) -> String {
        switch streak {
        case 0:
            return "motivation_start"
        case 1:
            return "motivation_day1"
        case 2...6:
            return "motivation_week"
        case 7:
            return "motivation_week_complete"
        case 8...29:
            return "motivation_building"
        case 30...:
            return "motivation_master"
        default:
            return "motivation_default"
        }
    }
}
