//
//  MeditacionesIAApp.swift
//  Meditaciones IA
//
//  Created by Claude on 2025-11-23.
//

import SwiftUI

@main
struct MeditacionesIAApp: App {
    @StateObject private var dataManager = DataManager()
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @AppStorage("selectedLanguage") private var selectedLanguage = "es"

    var body: some Scene {
        WindowGroup {
            if hasCompletedOnboarding {
                ContentView()
                    .environmentObject(dataManager)
                    .environment(\.locale, Locale(identifier: selectedLanguage))
            } else {
                WelcomeView(hasCompletedOnboarding: $hasCompletedOnboarding)
                    .environmentObject(dataManager)
                    .environment(\.locale, Locale(identifier: selectedLanguage))
            }
        }
    }
}
