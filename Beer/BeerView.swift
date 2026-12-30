import SwiftUI

struct BeerView: View {
    @StateObject private var motion = BeerMotion()
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.025, green: 0.035, blue: 0.055), Color(red: 0.13, green: 0.075, blue: 0.025)], startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea()
            VStack(spacing: 0) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("BEER").font(.system(size: 15, weight: .black, design: .rounded)).tracking(5)
                        Text("THE CLASSIC").font(.system(size: 8, weight: .semibold)).tracking(3).foregroundStyle(.white.opacity(0.42))
                    }
                    Spacer()
                    Image(systemName: "gyroscope").font(.system(size: 19)).foregroundStyle(.white.opacity(0.55))
                }.foregroundStyle(.white.opacity(0.9)).padding(.top, 18)
                Spacer(minLength: 10)
                ZStack {
                    RoundedRectangle(cornerRadius: 30).stroke(.white.opacity(0.48), lineWidth: 6).frame(width: 218, height: 330)
                        .overlay(alignment: .trailing) {
                            RoundedRectangle(cornerRadius: 24).stroke(.white.opacity(0.42), lineWidth: 6).frame(width: 54, height: 176).offset(x: 42, y: 4)
                        }.shadow(color: .black.opacity(0.35), radius: 22, y: 14)
                    BeerLiquid(level: motion.level).frame(width: 202, height: 314).clipShape(RoundedRectangle(cornerRadius: 22))
                    VStack(spacing: 5) {
                        Text(motion.level < 0.015 ? "ПУСТО!" : "\(Int(motion.level * 100))%").font(.system(size: 27, weight: .black, design: .rounded))
                        Text(motion.level < 0.015 ? "ЕЩЁ ПО КРУЖЕЧКЕ?" : "ICE COLD").font(.system(size: 9, weight: .bold, design: .rounded)).tracking(2.5)
                    }.foregroundStyle(.white.opacity(0.94)).shadow(color: .black.opacity(0.4), radius: 5, y: 2)
                }.frame(height: 360)
                Spacer(minLength: 24)
                VStack(spacing: 8) {
                    Text(motion.level < 0.015 ? "🍻" : (motion.isDrinking ? "БУДЬ ЗДОРОВ!" : "НАКЛОНИ iPHONE, ЧТОБЫ ВЫПИТЬ"))
                        .font(.system(size: 12, weight: .bold, design: .rounded)).tracking(1.3).foregroundStyle(.white.opacity(0.78))
                    Text("НАКЛОН НАЗАД — НАПОЛНИТЬ").font(.system(size: 9, weight: .medium, design: .rounded)).tracking(1.5).foregroundStyle(.white.opacity(0.35))
                }.multilineTextAlignment(.center)
                Spacer(minLength: 28)
                Button(action: motion.reset) {
                    Label("ЕЩЁ РАЗ", systemImage: "arrow.clockwise").font(.system(size: 12, weight: .bold, design: .rounded)).tracking(1.6)
                        .foregroundStyle(.white).padding(.horizontal, 28).padding(.vertical, 15)
                        .background(.white.opacity(0.10), in: Capsule()).overlay(Capsule().stroke(.white.opacity(0.18), lineWidth: 1))
                }.padding(.bottom, 22)
            }.padding(.horizontal, 26)
        }.onAppear(perform: motion.start).onDisappear(perform: motion.stop).statusBarHidden()
    }
}

private struct BeerLiquid: View {
    let level: Double
    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .bottom) {
                Rectangle().fill(LinearGradient(colors: [Color(red: 1, green: 0.79, blue: 0.22), Color(red: 0.94, green: 0.48, blue: 0.045), Color(red: 0.58, green: 0.23, blue: 0.015)], startPoint: .top, endPoint: .bottom))
                    .frame(height: proxy.size.height * level)
                    .overlay(alignment: .top) {
                        if level > 0.015 { FoamLine().fill(.white.opacity(0.82)).frame(height: 13).blur(radius: 1.5).padding(.horizontal, 3).offset(y: -5) }
                    }
                    .overlay { BubbleField().opacity(level > 0.02 ? 0.75 : 0) }
                    .frame(maxHeight: .infinity, alignment: .bottom)
                HStack { Rectangle().fill(.white.opacity(0.24)).frame(width: 3); Spacer(); Rectangle().fill(.white.opacity(0.13)).frame(width: 2) }.padding(.horizontal, 8)
            }
        }.animation(.linear(duration: 0.12), value: level)
    }
}
private struct FoamLine: Shape {
    func path(in r: CGRect) -> Path {
        Path { p in
            p.move(to: CGPoint(x: 0, y: r.midY))
            p.addCurve(to: CGPoint(x: r.maxX, y: r.midY), control1: CGPoint(x: r.width * 0.3, y: -2), control2: CGPoint(x: r.width * 0.7, y: r.height + 2))
            p.addLine(to: CGPoint(x: r.maxX, y: r.maxY)); p.addLine(to: CGPoint(x: 0, y: r.maxY)); p.closeSubpath()
        }
    }
}
private struct BubbleField: View {
    var body: some View {
        TimelineView(.animation(minimumInterval: 0.08)) { timeline in
            Canvas { context, size in
                let t = timeline.date.timeIntervalSinceReferenceDate
                for i in 0..<22 {
                    let phase = t * (0.25 + Double(i % 5) * 0.07) + Double(i) * 1.7
                    let x = CGFloat((i * 43 + 17) % max(1, Int(size.width)))
                    let y = size.height - CGFloat(phase.truncatingRemainder(dividingBy: 1)) * size.height
                    let d = CGFloat(2 + i % 4)
                    context.fill(Path(ellipseIn: CGRect(x: x, y: y, width: d, height: d)), with: .color(.white.opacity(0.28)))
                }
            }
        }
    }
}
