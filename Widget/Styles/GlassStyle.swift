import SwiftUI

struct GlassCard: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(16)
            .background {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay {
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .fill(
                                LinearGradient(
                                    colors: [.white.opacity(0.12), .white.opacity(0.03)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                    }
                    .overlay {
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .stroke(.white.opacity(0.15), lineWidth: 1)
                    }
                    .shadow(color: .black.opacity(0.15), radius: 12, x: 0, y: 6)
            }
    }
}

struct GlassInset: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(12)
            .background {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(.black.opacity(0.1))
                    .overlay {
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(.white.opacity(0.05), lineWidth: 1)
                    }
            }
    }
}

struct GlassChip: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(.white.opacity(0.06))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(.white.opacity(0.08), lineWidth: 1)
                    }
            }
    }
}

struct AccentLine: View {
    var body: some View {
        LinearGradient(
            colors: [Color(hex: 0x78dcff), Color(hex: 0x4facfe), Color(hex: 0x00f2fe)],
            startPoint: .leading,
            endPoint: .trailing
        )
        .frame(width: 50, height: 3)
        .clipShape(Capsule())
        .shadow(color: Color(hex: 0x78dcff).opacity(0.4), radius: 6)
    }
}

struct WidgetLabel: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 5) {
            Image(systemName: icon)
                .font(.system(size: 11, weight: .semibold))
                .opacity(0.7)
            Text(text)
                .font(.system(size: 12, weight: .bold))
        }
        .foregroundStyle(Color(hex: 0x78dcff).opacity(0.6))
    }
}

struct EventBar: View {
    let color: Color

    var body: some View {
        RoundedRectangle(cornerRadius: 2)
            .fill(color)
            .frame(width: 3, height: 30)
            .shadow(color: color.opacity(0.4), radius: 4)
    }
}

struct GaugeRing: View {
    let value: Double
    let color: Color
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            ZStack {
                Circle()
                    .stroke(.white.opacity(0.06), lineWidth: 4)
                    .frame(width: 44, height: 44)

                Circle()
                    .trim(from: 0, to: value)
                    .stroke(color, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                    .frame(width: 44, height: 44)
                    .rotationEffect(.degrees(-90))
                    .shadow(color: color.opacity(0.3), radius: 4)

                Text("\(Int(value * 100))%")
                    .font(.system(size: 11, weight: .heavy, design: .rounded))
            }

            Text(label)
                .font(.system(size: 8, weight: .bold))
                .textCase(.uppercase)
                .tracking(0.5)
                .foregroundStyle(.white.opacity(0.35))
        }
    }
}

struct BatteryBar: View {
    let level: Double
    let color: Color

    var body: some View {
        GeometryReader { geo in
            Capsule()
                .fill(.white.opacity(0.06))
                .overlay(alignment: .leading) {
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [color, color.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geo.size.width * level)
                        .shadow(color: color.opacity(0.3), radius: 4)
                }
        }
        .frame(height: 5)
    }
}

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: alpha
        )
    }
}

extension View {
    func glassCard() -> some View { modifier(GlassCard()) }
    func glassInset() -> some View { modifier(GlassInset()) }
    func glassChip() -> some View { modifier(GlassChip()) }
}
