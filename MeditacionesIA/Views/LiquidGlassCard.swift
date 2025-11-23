//
//  LiquidGlassCard.swift
//  Meditaciones IA
//
//  Created by Claude on 2025-11-23.
//

import SwiftUI

struct LiquidGlassCard<Content: View>: View {
    let content: Content
    var padding: CGFloat = 20
    var cornerRadius: CGFloat = 25

    init(padding: CGFloat = 20, cornerRadius: CGFloat = 25, @ViewBuilder content: () -> Content) {
        self.padding = padding
        self.cornerRadius = cornerRadius
        self.content = content()
    }

    var body: some View {
        content
            .padding(padding)
            .background(
                ZStack {
                    // Base glass effect
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.15),
                                    Color.white.opacity(0.05)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )

                    // Shimmer overlay
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .fill(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.3),
                                    Color.clear,
                                    Color.white.opacity(0.2)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .rotationEffect(.degrees(45))
                        .blur(radius: 20)

                    // Border glow
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.4),
                                    Color.cyan.opacity(0.3),
                                    Color.purple.opacity(0.3),
                                    Color.white.opacity(0.4)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                }
            )
            .background(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(.ultraThinMaterial)
            )
            .shadow(color: Color.purple.opacity(0.3), radius: 20, x: 0, y: 10)
            .shadow(color: Color.cyan.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}

struct AnimatedGradientBackground: View {
    @State private var animateGradient = false

    var body: some View {
        LinearGradient(
            colors: animateGradient ? [
                Color(red: 0.15, green: 0.05, blue: 0.25),
                Color(red: 0.05, green: 0.15, blue: 0.3),
                Color(red: 0.1, green: 0.05, blue: 0.2)
            ] : [
                Color(red: 0.1, green: 0.05, blue: 0.2),
                Color(red: 0.05, green: 0.1, blue: 0.25),
                Color(red: 0.15, green: 0.05, blue: 0.25)
            ],
            startPoint: animateGradient ? .topLeading : .bottomLeading,
            endPoint: animateGradient ? .bottomTrailing : .topTrailing
        )
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeInOut(duration: 8).repeatForever(autoreverses: true)) {
                animateGradient.toggle()
            }
        }
    }
}

struct FloatingParticle: View {
    let size: CGFloat
    let color: Color
    @State private var yOffset: CGFloat = 0
    @State private var xOffset: CGFloat = 0
    @State private var opacity: Double = 0

    var body: some View {
        Circle()
            .fill(color.opacity(opacity))
            .frame(width: size, height: size)
            .blur(radius: size / 2)
            .offset(x: xOffset, y: yOffset)
            .onAppear {
                withAnimation(.easeInOut(duration: Double.random(in: 3...6)).repeatForever(autoreverses: true)) {
                    yOffset = CGFloat.random(in: -100...100)
                    xOffset = CGFloat.random(in: -50...50)
                    opacity = Double.random(in: 0.3...0.7)
                }
            }
    }
}

struct FloatingParticlesBackground: View {
    var body: some View {
        ZStack {
            ForEach(0..<15, id: \.self) { index in
                FloatingParticle(
                    size: CGFloat.random(in: 50...150),
                    color: [Color.purple, Color.cyan, Color.pink, Color.blue].randomElement() ?? .purple
                )
                .position(
                    x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                    y: CGFloat.random(in: 0...UIScreen.main.bounds.height)
                )
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()

        VStack(spacing: 20) {
            LiquidGlassCard {
                VStack(alignment: .leading) {
                    Text("Liquid Glass Card")
                        .font(.headline)
                        .foregroundStyle(.white)
                    Text("This is a beautiful iOS 26 liquid glass effect")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }
            }

            LiquidGlassCard {
                HStack {
                    Image(systemName: "sparkles")
                        .font(.largeTitle)
                        .foregroundStyle(.cyan)
                    VStack(alignment: .leading) {
                        Text("Colorful & Peaceful")
                            .font(.headline)
                            .foregroundStyle(.white)
                        Text("Perfect for meditation")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                }
            }
        }
        .padding()
    }
}
