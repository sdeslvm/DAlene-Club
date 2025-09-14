import SwiftUI

// MARK: - Новый загрузочный экран с неоновым кольцом и стеклянным фоном

struct DAleneLoadingOverlay: View {
    let progress: Double
    @State private var animateGradient = false
    @State private var animateRing = false

    var progressPercentage: Int { Int(progress * 100) }

    var body: some View {
        ZStack {
            // Анимированный градиентный фон
            AnimatedGradientBackground()
                .ignoresSafeArea()

            // Стеклянное окно с кольцом загрузки и текстом
            VStack(spacing: 36) {
                Spacer()
                ZStack {
                    GlassBackground(cornerRadius: 32)
                        .frame(width: 260, height: 260)
                        .shadow(color: Color.black.opacity(0.18), radius: 24, y: 8)

                    VStack(spacing: 28) {
                        NeonProgressRing(progress: progress, animate: $animateRing)
                            .frame(width: 120, height: 120)
                            .padding(.top, 12)

                        Text("Loading \(progressPercentage)%")
                            .font(.system(size: 26, weight: .semibold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color.cyan, Color.purple, Color.pink],
                                    startPoint: .leading, endPoint: .trailing
                                )
                            )
                            .shadow(color: Color.cyan.opacity(0.25), radius: 2, y: 1)
                    }
                }
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .onAppear {
            animateRing = true
        }
    }
}

// MARK: - Анимированный градиентный фон

struct AnimatedGradientBackground: View {
    @State private var animate = false

    var body: some View {
        LinearGradient(
            colors: [
                Color(hex: "#0f2027"),
                Color(hex: "#2c5364"),
                Color(hex: "#5B73FF"),
                Color(hex: "#FF6A88"),
                Color(hex: "#00D4FF")
            ],
            startPoint: animate ? .topLeading : .bottomTrailing,
            endPoint: animate ? .bottomTrailing : .topLeading
        )
        .animation(.easeInOut(duration: 5).repeatForever(autoreverses: true), value: animate)
        .onAppear { animate.toggle() }
        .blur(radius: 0.8)
    }
}

// MARK: - Стеклянный фон (Glassmorphism)

struct GlassBackground: View {
    var cornerRadius: CGFloat = 24

    var body: some View {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            .fill(.ultraThinMaterial)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [Color.white.opacity(0.25), Color.cyan.opacity(0.18)],
                            startPoint: .topLeading, endPoint: .bottomTrailing
                        ),
                        lineWidth: 1.5
                    )
            )
            .shadow(color: Color.white.opacity(0.08), radius: 8, y: 2)
    }
}

// MARK: - Неоновое кольцо загрузки

struct NeonProgressRing: View {
    let progress: Double
    @Binding var animate: Bool

    var body: some View {
        ZStack {
            // Фоновое кольцо
            Circle()
                .stroke(
                    LinearGradient(
                        colors: [Color(hex: "#232526"), Color(hex: "#414345")],
                        startPoint: .top, endPoint: .bottom
                    ),
                    lineWidth: 14
                )
                .opacity(0.22)

            // Прогресс с неоновым свечением
            Circle()
                .trim(from: 0, to: animate ? progress : 0)
                .stroke(
                    AngularGradient(
                        gradient: Gradient(colors: [
                            Color.cyan, Color.purple, Color.pink, Color.cyan
                        ]),
                        center: .center
                    ),
                    style: StrokeStyle(lineWidth: 14, lineCap: .round)
                )
                .shadow(color: Color.cyan.opacity(0.45), radius: 12, x: 0, y: 0)
                .shadow(color: Color.purple.opacity(0.25), radius: 24, x: 0, y: 0)
                .rotationEffect(.degrees(-90))
                .animation(.easeOut(duration: 1.2), value: animate)
                .animation(.easeInOut(duration: 0.5), value: progress)

            // Светящийся центр
            Circle()
                .fill(
                    RadialGradient(
                        gradient: Gradient(colors: [
                            Color.white.opacity(0.18),
                            Color.clear
                        ]),
                        center: .center,
                        startRadius: 0,
                        endRadius: 36
                    )
                )
                .frame(width: 72, height: 72)
        }
    }
}



// MARK: - Превью

#Preview("Vertical") {
    DAleneLoadingOverlay(progress: 0.2)
}

#Preview("Horizontal") {
    DAleneLoadingOverlay(progress: 0.2)
        .previewInterfaceOrientation(.landscapeRight)
}
