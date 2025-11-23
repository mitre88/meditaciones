//
//  ContentView.swift
//  Meditaciones IA
//
//  Created by Claude on 2025-11-23.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var dataManager: DataManager
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            MeditationView()
                .tabItem {
                    Label("meditation_tab", systemImage: "brain.head.profile")
                }
                .tag(0)

            ProgressView()
                .tabItem {
                    Label("progress_tab", systemImage: "chart.line.uptrend.xyaxis")
                }
                .tag(1)

            SettingsView()
                .tabItem {
                    Label("settings_tab", systemImage: "gearshape.fill")
                }
                .tag(2)
        }
        .preferredColorScheme(.dark)
    }
}

struct SettingsView: View {
    @AppStorage("selectedLanguage") private var selectedLanguage = "es"
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @EnvironmentObject var dataManager: DataManager

    var body: some View {
        NavigationStack {
            ZStack {
                // Gradient background
                LinearGradient(
                    colors: [
                        Color(red: 0.1, green: 0.05, blue: 0.2),
                        Color(red: 0.05, green: 0.1, blue: 0.25)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 20) {
                        // Language Selection
                        LiquidGlassCard {
                            VStack(alignment: .leading, spacing: 15) {
                                Text("language_settings")
                                    .font(.headline)
                                    .foregroundStyle(.white)

                                Picker("language_label", selection: $selectedLanguage) {
                                    Text("Spanish").tag("es")
                                    Text("English").tag("en")
                                    Text("Français").tag("fr")
                                }
                                .pickerStyle(.segmented)
                            }
                        }

                        // Notifications
                        LiquidGlassCard {
                            Toggle(isOn: $notificationsEnabled) {
                                VStack(alignment: .leading) {
                                    Text("notifications_label")
                                        .font(.headline)
                                        .foregroundStyle(.white)
                                    Text("notifications_description")
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.7))
                                }
                            }
                            .tint(.purple)
                        }

                        // Stats
                        LiquidGlassCard {
                            VStack(alignment: .leading, spacing: 10) {
                                Text("stats_title")
                                    .font(.headline)
                                    .foregroundStyle(.white)

                                HStack {
                                    VStack(alignment: .leading) {
                                        Text("total_sessions")
                                            .font(.caption)
                                            .foregroundStyle(.white.opacity(0.7))
                                        Text("\(dataManager.totalSessions)")
                                            .font(.title2)
                                            .fontWeight(.bold)
                                            .foregroundStyle(.cyan)
                                    }

                                    Spacer()

                                    VStack(alignment: .trailing) {
                                        Text("total_minutes")
                                            .font(.caption)
                                            .foregroundStyle(.white.opacity(0.7))
                                        Text("\(Int(dataManager.totalMinutes))")
                                            .font(.title2)
                                            .fontWeight(.bold)
                                            .foregroundStyle(.purple)
                                    }
                                }
                            }
                        }

                        // About
                        LiquidGlassCard {
                            VStack(alignment: .leading, spacing: 10) {
                                Text("about_title")
                                    .font(.headline)
                                    .foregroundStyle(.white)

                                Text("about_description")
                                    .font(.body)
                                    .foregroundStyle(.white.opacity(0.8))

                                Text("Version 1.0")
                                    .font(.caption)
                                    .foregroundStyle(.white.opacity(0.5))
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("settings_title")
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(DataManager())
}
