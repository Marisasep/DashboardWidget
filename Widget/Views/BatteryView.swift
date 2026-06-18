import SwiftUI

struct BatteryView: View {
    let battery: BatteryInfo

    private var barColor: Color {
        if battery.level > 50 { return Color(hex: 0x00d2d3) }
        if battery.level > 20 { return Color(hex: 0xfbbf24) }
        return Color(hex: 0xef4444)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            WidgetLabel(icon: "battery.100", text: "แบตเตอรี่")

            VStack(spacing: 8) {
                BatteryRow(
                    icon: "laptopcomputer",
                    name: "MacBook Pro",
                    level: battery.level,
                    color: barColor,
                    isCharging: battery.isCharging
                )
                .glassInset()
            }
        }
    }
}

struct BatteryRow: View {
    let icon: String
    let name: String
    let level: Int
    let color: Color
    let isCharging: Bool

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .frame(width: 24)
                .foregroundStyle(.white.opacity(0.6))

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 4) {
                    Text(name)
                        .font(.system(size: 11, weight: .medium))

                    if isCharging {
                        HStack(spacing: 2) {
                            Image(systemName: "bolt.fill")
                                .font(.system(size: 6))
                            Text("ชาร์จ")
                                .font(.system(size: 7, weight: .bold))
                        }
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(Color(hex: 0x00d2d3).opacity(0.15))
                        .foregroundStyle(Color(hex: 0x00d2d3))
                        .clipShape(Capsule())
                    }
                }

                BatteryBar(level: Double(level) / 100.0, color: color)
            }

            Text("\(level)%")
                .font(.system(size: 14, weight: .heavy, design: .rounded))
                .monospacedDigit()
                .frame(minWidth: 36, alignment: .trailing)
        }
    }
}
