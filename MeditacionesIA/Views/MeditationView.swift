//
//  MeditationView.swift
//  Meditaciones IA
//
//  Created by Claude on 2025-11-23.
//

import SwiftUI

struct MeditationView: View {
    @EnvironmentObject var dataManager: DataManager
    @StateObject private var aiService = AIService()
    @State private var selectedType: MeditationSession.MeditationType = .mindfulness
    @State private var duration: TimeInterval = 300 // 5 minutes default
    @State private var isSessionActive = false
    @State private var timeRemaining: TimeInterval = 300
    @State private var timer: Timer?
    @State private var showingCompletion = false
    @State private var sessionStartTime: Date?

    let durationOptions: [(String, TimeInterval)] = [
        ("3 min", 180),
        ("5 min", 300),
        ("10 min", 600),
        ("15 min", 900),
        ("20 min", 1200),
        ("30 min", 1800)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                AnimatedGradientBackground()

                ScrollView {
                    VStack(spacing: 25) {
                        // Greeting and streak
                        headerSection

                        // AI Suggestion Card
                        aiSuggestionCard

                        // Meditation Type Selector
                        meditationTypeSelector

                        // Timer Display
                        timerDisplay

                        // Duration Selector
                        if !isSessionActive {
                            durationSelector
                        }

                        // Start/Stop Button
                        actionButton

                        Spacer(minLength: 100)
                    }
                    .padding()
                }
            }
            .navigationTitle("meditation_title")
            .sheet(isPresented: $showingCompletion) {
                SessionCompletionView(
                    type: selectedType,
                    duration: duration - timeRemaining,
                    onDismiss: {
                        showingCompletion = false
                        resetSession()
                    }
                )
                .environmentObject(dataManager)
            }
        }
    }

    var headerSection: some View {
        LiquidGlassCard {
            VStack(alignment: .leading, spacing: 10) {
                Text("greeting_message")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)

                HStack {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(.orange)
                    Text("streak_label")
                        .foregroundStyle(.white.opacity(0.8))
                    Text("\(dataManager.currentStreak)")
                        .fontWeight(.bold)
                        .foregroundStyle(.orange)
                    Text("days")
                        .foregroundStyle(.white.opacity(0.8))
                }
                .font(.subheadline)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    var aiSuggestionCard: some View {
        LiquidGlassCard {
            VStack(alignment: .leading, spacing: 15) {
                HStack {
                    Image(systemName: "brain.head.profile.fill")
                        .font(.title2)
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.purple, .cyan],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )

                    Text("ai_suggestion_title")
                        .font(.headline)
                        .foregroundStyle(.white)

                    Spacer()

                    if aiService.isLoading {
                        ProgressView()
                            .tint(.cyan)
                    }
                }

                if !aiService.currentSuggestion.isEmpty {
                    Text(LocalizedStringKey(aiService.currentSuggestion))
                        .font(.body)
                        .foregroundStyle(.white.opacity(0.9))
                } else {
                    Text("ai_tap_for_suggestion")
                        .font(.body)
                        .foregroundStyle(.white.opacity(0.6))
                        .italic()
                }

                Button {
                    Task {
                        await aiService.generatePersonalizedSuggestion(
                            for: selectedType,
                            history: dataManager.userProgress.sessionHistory
                        )
                    }
                } label: {
                    HStack {
                        Image(systemName: "sparkles")
                        Text("generate_suggestion")
                    }
                    .font(.subheadline)
                    .foregroundStyle(.cyan)
                }
            }
        }
    }

    var meditationTypeSelector: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("meditation_type_label")
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, 5)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(MeditationSession.MeditationType.allCases, id: \.self) { type in
                        MeditationTypeButton(
                            type: type,
                            isSelected: selectedType == type
                        ) {
                            if !isSessionActive {
                                selectedType = type
                                Task {
                                    await aiService.generatePersonalizedSuggestion(
                                        for: type,
                                        history: dataManager.userProgress.sessionHistory
                                    )
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 5)
            }
        }
    }

    var timerDisplay: some View {
        ZStack {
            // Outer glow ring
            Circle()
                .stroke(
                    LinearGradient(
                        colors: [selectedType.color.opacity(0.3), selectedType.color.opacity(0.1)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 20
                )
                .frame(width: 280, height: 280)
                .blur(radius: 10)

            // Progress ring
            Circle()
                .trim(from: 0, to: isSessionActive ? CGFloat(timeRemaining / duration) : 1)
                .stroke(
                    LinearGradient(
                        colors: [selectedType.color, selectedType.color.opacity(0.5)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    style: StrokeStyle(lineWidth: 12, lineCap: .round)
                )
                .frame(width: 260, height: 260)
                .rotationEffect(.degrees(-90))
                .animation(.linear(duration: 1), value: timeRemaining)

            // Inner circle
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.1),
                            Color.white.opacity(0.05)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 240, height: 240)
                .overlay(
                    Circle()
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )

            // Time text
            VStack(spacing: 10) {
                Text(timeString(timeRemaining))
                    .font(.system(size: 56, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Text(LocalizedStringKey(selectedType.rawValue))
                    .font(.headline)
                    .foregroundStyle(selectedType.color)
            }
        }
        .padding(.vertical, 30)
    }

    var durationSelector: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("duration_label")
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, 5)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(durationOptions, id: \.1) { option in
                        Button {
                            duration = option.1
                            timeRemaining = option.1
                        } label: {
                            Text(option.0)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundStyle(duration == option.1 ? .white : .white.opacity(0.7))
                                .padding(.horizontal, 20)
                                .padding(.vertical, 12)
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(
                                            duration == option.1 ?
                                            LinearGradient(
                                                colors: [selectedType.color.opacity(0.6), selectedType.color.opacity(0.3)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            ) :
                                            LinearGradient(
                                                colors: [Color.white.opacity(0.1), Color.white.opacity(0.05)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(duration == option.1 ? selectedType.color : Color.clear, lineWidth: 1)
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 5)
            }
        }
    }

    var actionButton: some View {
        Button {
            if isSessionActive {
                stopSession()
            } else {
                startSession()
            }
        } label: {
            HStack {
                Image(systemName: isSessionActive ? "stop.circle.fill" : "play.circle.fill")
                    .font(.title2)

                Text(isSessionActive ? "stop_session" : "start_session")
                    .font(.title3)
                    .fontWeight(.semibold)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(
                LinearGradient(
                    colors: isSessionActive ? [.red.opacity(0.8), .orange.opacity(0.8)] : [selectedType.color.opacity(0.8), selectedType.color],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: (isSessionActive ? Color.red : selectedType.color).opacity(0.4), radius: 20, x: 0, y: 10)
        }
        .buttonStyle(.plain)
    }

    func startSession() {
        isSessionActive = true
        sessionStartTime = Date()
        timeRemaining = duration

        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                completeSession()
            }
        }
    }

    func stopSession() {
        timer?.invalidate()
        timer = nil
        isSessionActive = false

        // Save partial session
        if let startTime = sessionStartTime {
            let session = MeditationSession(
                date: startTime,
                duration: duration - timeRemaining,
                type: selectedType,
                completed: false,
                aiSuggestion: aiService.currentSuggestion
            )
            dataManager.addSession(session)
        }

        resetSession()
    }

    func completeSession() {
        timer?.invalidate()
        timer = nil
        isSessionActive = false

        // Save completed session
        if let startTime = sessionStartTime {
            let session = MeditationSession(
                date: startTime,
                duration: duration,
                type: selectedType,
                completed: true,
                aiSuggestion: aiService.currentSuggestion
            )
            dataManager.addSession(session)
        }

        showingCompletion = true
    }

    func resetSession() {
        timeRemaining = duration
        sessionStartTime = nil
    }

    func timeString(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct MeditationTypeButton: View {
    let type: MeditationSession.MeditationType
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: isSelected ? [type.color.opacity(0.6), type.color.opacity(0.3)] : [Color.white.opacity(0.1), Color.white.opacity(0.05)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 60, height: 60)

                    Image(systemName: type.icon)
                        .font(.title2)
                        .foregroundStyle(isSelected ? .white : type.color.opacity(0.7))
                }

                Text(LocalizedStringKey(type.rawValue))
                    .font(.caption)
                    .foregroundStyle(isSelected ? .white : .white.opacity(0.7))
                    .fontWeight(isSelected ? .semibold : .regular)
            }
            .frame(width: 90)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(isSelected ? Color.white.opacity(0.1) : Color.clear)
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(isSelected ? type.color : Color.clear, lineWidth: 1)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

struct SessionCompletionView: View {
    let type: MeditationSession.MeditationType
    let duration: TimeInterval
    let onDismiss: () -> Void
    @EnvironmentObject var dataManager: DataManager
    @StateObject private var aiService = AIService()

    var body: some View {
        ZStack {
            Color.black.opacity(0.9).ignoresSafeArea()

            VStack(spacing: 30) {
                Spacer()

                // Success animation
                ZStack {
                    Circle()
                        .fill(type.color.opacity(0.3))
                        .frame(width: 200, height: 200)
                        .blur(radius: 40)

                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 100))
                        .foregroundStyle(type.color)
                }

                VStack(spacing: 15) {
                    Text("session_complete")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Text("completed_duration \(Int(duration / 60)) min")
                        .font(.title3)
                        .foregroundStyle(.white.opacity(0.8))
                }

                // Stats
                HStack(spacing: 40) {
                    VStack {
                        Text("\(dataManager.totalSessions)")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundStyle(.cyan)
                        Text("total_sessions")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))
                    }

                    VStack {
                        Text("\(dataManager.currentStreak)")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundStyle(.orange)
                        Text("day_streak")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.1))
                )

                Spacer()

                Button(action: onDismiss) {
                    Text("done_button")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [type.color, type.color.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 40)
            }
        }
    }
}

#Preview {
    MeditationView()
        .environmentObject(DataManager())
}
