//
//  ProgressView.swift
//  Meditaciones IA
//
//  Created by Claude on 2025-11-23.
//

import SwiftUI
import Charts

struct ProgressView: View {
    @EnvironmentObject var dataManager: DataManager
    @StateObject private var aiService = AIService()

    var body: some View {
        NavigationStack {
            ZStack {
                AnimatedGradientBackground()

                ScrollView {
                    VStack(spacing: 25) {
                        // Overview Stats
                        overviewSection

                        // Weekly Chart
                        weeklyChartSection

                        // Achievements
                        achievementsSection

                        // Recent Sessions
                        recentSessionsSection

                        Spacer(minLength: 100)
                    }
                    .padding()
                }
            }
            .navigationTitle("progress_tab")
        }
    }

    var overviewSection: some View {
        VStack(spacing: 15) {
            // Main stats
            HStack(spacing: 15) {
                StatCard(
                    title: "total_sessions",
                    value: "\(dataManager.totalSessions)",
                    icon: "brain.head.profile.fill",
                    color: .purple
                )

                StatCard(
                    title: "total_minutes",
                    value: "\(Int(dataManager.totalMinutes))",
                    icon: "clock.fill",
                    color: .cyan
                )
            }

            HStack(spacing: 15) {
                StatCard(
                    title: "current_streak",
                    value: "\(dataManager.currentStreak)",
                    icon: "flame.fill",
                    color: .orange
                )

                StatCard(
                    title: "average_session",
                    value: "\(Int(dataManager.averageSessionDuration())) min",
                    icon: "chart.bar.fill",
                    color: .green
                )
            }

            // Motivational message
            LiquidGlassCard {
                HStack {
                    Image(systemName: "sparkles")
                        .font(.title2)
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.yellow, .orange],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )

                    Text(LocalizedStringKey(aiService.getMotivationalMessage(streak: dataManager.currentStreak)))
                        .font(.body)
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.leading)

                    Spacer()
                }
            }
        }
    }

    var weeklyChartSection: some View {
        LiquidGlassCard {
            VStack(alignment: .leading, spacing: 20) {
                Text("weekly_activity")
                    .font(.headline)
                    .foregroundStyle(.white)

                let weekSessions = dataManager.sessionsThisWeek()
                if !weekSessions.isEmpty {
                    WeeklyActivityChart(sessions: weekSessions)
                        .frame(height: 200)
                } else {
                    VStack(spacing: 10) {
                        Image(systemName: "chart.bar.xaxis")
                            .font(.largeTitle)
                            .foregroundStyle(.white.opacity(0.3))

                        Text("no_data_yet")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.6))
                    }
                    .frame(height: 200)
                    .frame(maxWidth: .infinity)
                }
            }
        }
    }

    var achievementsSection: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("achievements_title")
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, 5)

            if !dataManager.userProgress.achievements.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(dataManager.userProgress.achievements) { achievement in
                            AchievementCard(achievement: achievement)
                        }
                    }
                    .padding(.horizontal, 5)
                }
            } else {
                LiquidGlassCard {
                    VStack(spacing: 10) {
                        Image(systemName: "trophy.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.yellow.opacity(0.3))

                        Text("no_achievements_yet")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.6))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                }
            }
        }
    }

    var recentSessionsSection: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("recent_sessions")
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, 5)

            if !dataManager.recentSessions.isEmpty {
                VStack(spacing: 12) {
                    ForEach(dataManager.recentSessions) { session in
                        SessionHistoryRow(session: session)
                    }
                }
            } else {
                LiquidGlassCard {
                    VStack(spacing: 10) {
                        Image(systemName: "list.bullet")
                            .font(.largeTitle)
                            .foregroundStyle(.white.opacity(0.3))

                        Text("no_sessions_yet")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.6))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                }
            }
        }
    }
}

struct StatCard: View {
    let title: LocalizedStringKey
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        LiquidGlassCard(padding: 15) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: icon)
                        .font(.title2)
                        .foregroundStyle(color)

                    Spacer()
                }

                Text(value)
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

struct AchievementCard: View {
    let achievement: UserProgress.Achievement

    var body: some View {
        VStack(spacing: 12) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [.yellow.opacity(0.6), .orange.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 70, height: 70)

                Image(systemName: achievement.icon)
                    .font(.largeTitle)
                    .foregroundStyle(.white)
            }

            VStack(spacing: 5) {
                Text(LocalizedStringKey(achievement.title))
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                Text(achievement.dateEarned.formatted(date: .abbreviated, time: .omitted))
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.6))
            }
        }
        .frame(width: 120)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [Color.white.opacity(0.15), Color.white.opacity(0.05)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.yellow.opacity(0.3), lineWidth: 1)
                )
        )
    }
}

struct SessionHistoryRow: View {
    let session: MeditationSession

    var body: some View {
        LiquidGlassCard(padding: 15) {
            HStack {
                // Icon
                ZStack {
                    Circle()
                        .fill(session.type.color.opacity(0.2))
                        .frame(width: 50, height: 50)

                    Image(systemName: session.type.icon)
                        .font(.title3)
                        .foregroundStyle(session.type.color)
                }

                VStack(alignment: .leading, spacing: 5) {
                    Text(LocalizedStringKey(session.type.rawValue))
                        .font(.headline)
                        .foregroundStyle(.white)

                    HStack {
                        Text(session.date.formatted(date: .abbreviated, time: .shortened))
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))

                        Text("•")
                            .foregroundStyle(.white.opacity(0.4))

                        Text("\(Int(session.duration / 60)) min")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                }

                Spacer()

                if session.completed {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .font(.title3)
                }
            }
        }
    }
}

struct WeeklyActivityChart: View {
    let sessions: [MeditationSession]

    var dailyData: [(String, Double)] {
        let calendar = Calendar.current
        let today = Date()
        var data: [(String, Double)] = []

        for i in (0..<7).reversed() {
            guard let date = calendar.date(byAdding: .day, value: -i, to: today) else { continue }
            let dayStart = calendar.startOfDay(for: date)
            let dayEnd = calendar.date(byAdding: .day, value: 1, to: dayStart) ?? dayStart

            let daysSessions = sessions.filter { session in
                session.date >= dayStart && session.date < dayEnd
            }

            let totalMinutes = daysSessions.reduce(0.0) { $0 + ($1.duration / 60.0) }

            let formatter = DateFormatter()
            formatter.dateFormat = "EEE"
            let dayName = formatter.string(from: date)

            data.append((dayName, totalMinutes))
        }

        return data
    }

    var body: some View {
        VStack(alignment: .leading) {
            Chart {
                ForEach(dailyData, id: \.0) { item in
                    BarMark(
                        x: .value("Day", item.0),
                        y: .value("Minutes", item.1)
                    )
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.cyan, .purple],
                            startPoint: .bottom,
                            endPoint: .top
                        )
                    )
                    .cornerRadius(8)
                }
            }
            .chartXAxis {
                AxisMarks { value in
                    AxisValueLabel()
                        .foregroundStyle(.white.opacity(0.7))
                }
            }
            .chartYAxis {
                AxisMarks { value in
                    AxisValueLabel()
                        .foregroundStyle(.white.opacity(0.7))
                }
            }
        }
    }
}

#Preview {
    ProgressView()
        .environmentObject(DataManager())
}
