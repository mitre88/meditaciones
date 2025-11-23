//
//  WelcomeView.swift
//  Meditaciones IA
//
//  Created by Claude on 2025-11-23.
//

import SwiftUI

struct WelcomeView: View {
    @Binding var hasCompletedOnboarding: Bool
    @AppStorage("selectedLanguage") private var selectedLanguage = "es"
    @State private var currentPage = 0
    @State private var showLanguagePicker = true

    var body: some View {
        ZStack {
            // Animated gradient background
            AnimatedGradientBackground()

            // Floating particles
            FloatingParticlesBackground()
                .opacity(0.3)

            if showLanguagePicker {
                languageSelectionView
            } else {
                TabView(selection: $currentPage) {
                    welcomePage
                        .tag(0)

                    featuresPage
                        .tag(1)

                    aiFeaturePage
                        .tag(2)

                    startPage
                        .tag(3)
                }
                .tabViewStyle(.page(indexDisplayMode: .always))
                .indexViewStyle(.page(backgroundDisplayMode: .always))
            }
        }
        .preferredColorScheme(.dark)
    }

    var languageSelectionView: some View {
        VStack(spacing: 40) {
            Spacer()

            // Logo and title
            VStack(spacing: 20) {
                // App icon
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [.purple.opacity(0.6), .cyan.opacity(0.6)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 120, height: 120)
                        .blur(radius: 30)

                    Image(systemName: "brain.head.profile.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.cyan, .purple, .pink],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }

                Text("Meditaciones IA")
                    .font(.system(size: 42, weight: .bold, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.white, .cyan.opacity(0.9)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )

                Text("Powered by Apple Intelligence")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.6))
            }

            Spacer()

            // Language selection
            VStack(spacing: 20) {
                Text("Select your language")
                    .font(.headline)
                    .foregroundStyle(.white)

                VStack(spacing: 15) {
                    LanguageButton(title: "Español", flag: "🇪🇸", code: "es", selected: $selectedLanguage)
                    LanguageButton(title: "English", flag: "🇺🇸", code: "en", selected: $selectedLanguage)
                    LanguageButton(title: "Français", flag: "🇫🇷", code: "fr", selected: $selectedLanguage)
                }
            }

            Spacer()

            // Continue button
            Button {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                    showLanguagePicker = false
                }
            } label: {
                Text("Continue")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [.purple, .cyan],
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

    var welcomePage: some View {
        VStack(spacing: 30) {
            Spacer()

            VStack(spacing: 20) {
                Image(systemName: "sparkles")
                    .font(.system(size: 80))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.cyan, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Text("welcome_title")
                    .font(.system(size: 38, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                Text("welcome_description")
                    .font(.title3)
                    .foregroundStyle(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }

            Spacer()
        }
    }

    var featuresPage: some View {
        VStack(spacing: 30) {
            Spacer()

            Text("features_title")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(.white)

            VStack(spacing: 20) {
                FeatureRow(icon: "timer", color: .cyan, title: "feature_timer", description: "feature_timer_desc")
                FeatureRow(icon: "chart.line.uptrend.xyaxis", color: .purple, title: "feature_progress", description: "feature_progress_desc")
                FeatureRow(icon: "brain.head.profile", color: .pink, title: "feature_types", description: "feature_types_desc")
            }
            .padding(.horizontal, 30)

            Spacer()
        }
    }

    var aiFeaturePage: some View {
        VStack(spacing: 30) {
            Spacer()

            VStack(spacing: 20) {
                Image(systemName: "brain.filled.head.profile")
                    .font(.system(size: 80))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.purple, .pink, .cyan],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Text("ai_feature_title")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                Text("ai_feature_description")
                    .font(.title3)
                    .foregroundStyle(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }

            Spacer()
        }
    }

    var startPage: some View {
        VStack(spacing: 40) {
            Spacer()

            VStack(spacing: 20) {
                Image(systemName: "hands.sparkles.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.green, .cyan],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Text("ready_title")
                    .font(.system(size: 38, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)

                Text("ready_description")
                    .font(.title3)
                    .foregroundStyle(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }

            Spacer()

            Button {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                    hasCompletedOnboarding = true
                }
            } label: {
                HStack {
                    Text("start_button")
                        .font(.title2)
                        .fontWeight(.semibold)

                    Image(systemName: "arrow.right.circle.fill")
                        .font(.title2)
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(
                    LinearGradient(
                        colors: [.purple, .cyan],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .shadow(color: .purple.opacity(0.5), radius: 20, x: 0, y: 10)
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 60)
        }
    }
}

struct LanguageButton: View {
    let title: String
    let flag: String
    let code: String
    @Binding var selected: String

    var body: some View {
        Button {
            selected = code
        } label: {
            HStack {
                Text(flag)
                    .font(.largeTitle)

                Text(title)
                    .font(.title3)
                    .fontWeight(.medium)

                Spacer()

                if selected == code {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .font(.title2)
                }
            }
            .foregroundStyle(.white)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(selected == code ? Color.white.opacity(0.2) : Color.white.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(selected == code ? Color.cyan : Color.clear, lineWidth: 2)
                    )
            )
        }
        .buttonStyle(.plain)
    }
}

struct FeatureRow: View {
    let icon: String
    let color: Color
    let title: LocalizedStringKey
    let description: LocalizedStringKey

    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.largeTitle)
                .foregroundStyle(color)
                .frame(width: 60)

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(.white)

                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.7))
            }

            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white.opacity(0.1))
        )
    }
}

#Preview {
    WelcomeView(hasCompletedOnboarding: .constant(false))
        .environmentObject(DataManager())
}
