import SwiftUI

struct BeerView: View {
    @StateObject private var motion = BeerMotion()

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                // The physical iPhone is the glass: the beer fills the whole display.
                LinearGradient(
                    colors: [
                        Color(red: 0.015, green: 0.035, blue: 0.085),
                        Color(red: 0.035, green: 0.09, blue: 0.15),
                        Color(red: 0.015, green: 0.025, blue: 0.055)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                BeerLiquid(level: motion.level)
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    HStack {
                        Text("BEER")
                            .font(.system(size: 12, weight: .black, design: .rounded))
                            .tracking(4)
                        Spacer()
                        Image(systemName: "drop.fill")
                            .font(.system(size: 13, weight: .semibold))
                    }
                    .foregroundStyle(.white.opacity(0.52))
                    .padding(.horizontal, 26)
                    .padding(.top, 14)

                    Spacer()

                    VStack(spacing: 12) {
                        Text(motion.level <= 0.015 ? "ПУСТО!" : (motion.isDrinking ? "БУДЬ ЗДОРОВ!" : "НАКЛОНИ, ЧТОБЫ ВЫПИТЬ"))
                            .font(.system(size: 12, weight: .black, design: .rounded))
                            .tracking(1.7)
                            .foregroundStyle(.white.opacity(0.9))
                            .shadow(color: .black.opacity(0.35), radius: 8, y: 2)

                        Button(action: motion.reset) {
                            Label("ЕЩЁ РАЗ", systemImage: "arrow.clockwise")
                                .font(.system(size: 11, weight: .bold, design: .rounded))
                                .tracking(1.4)
                                .foregroundStyle(.white)
                                .padding(.horizontal, 22)
                                .padding(.vertical, 12)
                                .background(.ultraThinMaterial.opacity(0.72), in: Capsule())
                                .overlay(Capsule().stroke(.white.opacity(0.24), lineWidth: 1))
                        }
                    }
                    .padding(.bottom, max(28, proxy.safeAreaInsets.bottom + 18))
                }
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .clipped()
        }
        .onAppear(perform: motion.start)
        .onDisappear(perform: motion.stop)
        .statusBarHidden()
        .persistentSystemOverlays(.hidden)
        .preferredColorScheme(.dark)
    }
}

private struct BeerLiquid: View {
    let level: Double

    var body: some View {
        GeometryReader { proxy in
            let height = proxy.size.height * CGFloat(min(max(level, 0), 1)) * 0.82

            ZStack(alignment: .bottom) {
                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 1.0, green: 0.78, blue: 0.18),
                                Color(red: 1.0, green: 0.57, blue: 0.035),
                                Color(red: 0.69, green: 0.29, blue: 0.015)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(height: height)
                    .overlay {
                        BeerBubbles()
                            .opacity(level > 0.02 ? 0.85 : 0)
                            .clipped()
                    }
                    .overlay(alignment: .top) {
                        if level > 0.015 {
                            FoamHead()
                                .fill(
                                    LinearGradient(
                                        colors: [.white, Color(red: 0.91, green: 0.91, blue: 0.87)],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .frame(height: 34)
                                .shadow(color: .white.opacity(0.34), radius: 10, y: 2)
                                .offset(y: -24)
                        }
                    }
                    .frame(maxHeight: .infinity, alignment: .bottom)
                    .overlay(alignment: .top) {
                        if level > 0.015 {
                            FoamBubbles()
                                .frame(height: 42)
                                .offset(y: -38)
                        }
                    }

                // Soft glass reflections running down the display.
                HStack(spacing: 0) {
                    LinearGradient(colors: [.white.opacity(0.12), .clear], startPoint: .leading, endPoint: .trailing)
                        .frame(width: 18)
                    Spacer()
                    LinearGradient(colors: [.clear, .white.opacity(0.07)], startPoint: .leading, endPoint: .trailing)
                        .frame(width: 10)
                }
                .padding(.horizontal, 5)
                .allowsHitTesting(false)
            }
        }
        .animation(.interactiveSpring(response: 0.28, dampingFraction: 0.86), value: level)
    }
}

private struct FoamHead: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.move(to: CGPoint(x: 0, y: rect.height * 0.43))
            path.addCurve(
                to: CGPoint(x: rect.width, y: rect.height * 0.42),
                control1: CGPoint(x: rect.width * 0.22, y: -rect.height * 0.08),
                control2: CGPoint(x: rect.width * 0.68, y: rect.height * 0.95)
            )
            path.addLine(to: CGPoint(x: rect.width, y: rect.height))
            path.addLine(to: CGPoint(x: 0, y: rect.height))
            path.closeSubpath()
        }
    }
}

private struct BeerBubbles: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 0.07)) { timeline in
            Canvas { context, size in
                let time = timeline.date.timeIntervalSinceReferenceDate
                for index in 0..<72 {
                    let seed = Double(index)
                    let x = CGFloat((index * 67 + 19) % max(1, Int(size.width)))
                    let speed = 0.12 + Double(index % 7) * 0.035
                    let progress = (time * speed + seed * 0.137).truncatingRemainder(dividingBy: 1)
                    let diameter = CGFloat(2 + index % 6)
                    let y = size.height - CGFloat(progress) * size.height
                    let rect = CGRect(x: x, y: y, width: diameter, height: diameter)
                    context.fill(Path(ellipseIn: rect), with: .color(.white.opacity(0.18)))
                    context.stroke(Path(ellipseIn: rect.insetBy(dx: 0.5, dy: 0.5)), with: .color(.white.opacity(0.23)), lineWidth: 0.7)
                }
            }
        }
    }
}

private struct FoamBubbles: View {
    var body: some View {
        Canvas { context, size in
            for index in 0..<95 {
                let x = CGFloat((index * 47 + 13) % max(1, Int(size.width)))
                let y = CGFloat((index * 29 + 7) % max(1, Int(size.height)))
                let diameter = CGFloat(1 + index % 5)
                context.fill(
                    Path(ellipseIn: CGRect(x: x, y: y, width: diameter, height: diameter)),
                    with: .color(Color(red: 0.72, green: 0.74, blue: 0.73).opacity(0.3))
                )
            }
        }
        .allowsHitTesting(false)
    }
}
