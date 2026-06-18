import SwiftUI
import WidgetKit

struct DashboardWidgetView: View {
    let entry: DashboardEntry

    @Environment(\.widgetFamily) var family

    var body: some View {
        switch family {
        case .systemLarge, .systemExtraLarge:
            largeLayout
        case .systemMedium:
            mediumLayout
        default:
            smallLayout
        }
    }

    // MARK: - Large (full dashboard)

    private var largeLayout: some View {
        VStack(alignment: .leading, spacing: 12) {
            ClockView(date: entry.date)
            CalendarView(events: entry.events, currentDate: entry.date)
            BatteryView(battery: entry.battery)
        }
        .containerBackground(for: .widget) {
            widgetBackground
        }
    }

    // MARK: - Medium (clock + next event)

    private var mediumLayout: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(entry.date, style: .time)
                    .font(.system(size: 36, weight: .heavy, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.white, Color(hex: 0x78dcff)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                let thaiDays = ["อาทิตย์","จันทร์","อังคาร","พุธ","พฤหัสบดี","ศุกร์","เสาร์"]
                let thaiMonths = ["ม.ค.","ก.พ.","มี.ค.","เม.ย.","พ.ค.","มิ.ย.","ก.ค.","ส.ค.","ก.ย.","ต.ค.","พ.ย.","ธ.ค."]
                let weekday = Calendar.current.component(.weekday, from: entry.date)
                let day = Calendar.current.component(.day, from: entry.date)
                let month = Calendar.current.component(.month, from: entry.date)

                Text("วัน\(thaiDays[weekday - 1]) \(day) \(thaiMonths[month - 1])")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.white.opacity(0.6))

                AccentLine()
                    .padding(.top, 2)

                Spacer()

                HStack(spacing: 4) {
                    Image(systemName: entry.battery.isCharging ? "bolt.fill" : "battery.100")
                        .font(.system(size: 10))
                        .foregroundStyle(Color(hex: 0x00d2d3))
                    Text("\(entry.battery.level)%")
                        .font(.system(size: 11, weight: .bold))
                        .monospacedDigit()
                        .foregroundStyle(.white.opacity(0.5))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            VStack(alignment: .leading, spacing: 6) {
                WidgetLabel(icon: "calendar", text: "นัดหมาย")

                if entry.events.isEmpty {
                    Text("ไม่มีนัดหมาย")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.3))
                } else {
                    ForEach(entry.events.prefix(3)) { event in
                        HStack(spacing: 6) {
                            RoundedRectangle(cornerRadius: 1.5)
                                .fill(eventColor(event.calendarColor))
                                .frame(width: 3, height: 22)

                            VStack(alignment: .leading, spacing: 1) {
                                Text(event.title)
                                    .font(.system(size: 11, weight: .medium))
                                    .lineLimit(1)
                                Text(event.startDate, style: .time)
                                    .font(.system(size: 9))
                                    .foregroundStyle(.white.opacity(0.4))
                            }
                        }
                        .glassChip()
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .containerBackground(for: .widget) {
            widgetBackground
        }
    }

    // MARK: - Small (clock only)

    private var smallLayout: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(entry.date, style: .time)
                .font(.system(size: 36, weight: .heavy, design: .rounded))
                .foregroundStyle(
                    LinearGradient(
                        colors: [.white, Color(hex: 0x78dcff)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            let thaiDays = ["อา.","จ.","อ.","พ.","พฤ.","ศ.","ส."]
            let weekday = Calendar.current.component(.weekday, from: entry.date)
            let day = Calendar.current.component(.day, from: entry.date)

            Text("\(thaiDays[weekday - 1]) \(day)")
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(.white.opacity(0.6))

            AccentLine()
                .padding(.top, 2)

            Spacer()

            HStack(spacing: 4) {
                Image(systemName: entry.battery.isCharging ? "bolt.fill" : "battery.100")
                    .font(.system(size: 10))
                    .foregroundStyle(Color(hex: 0x00d2d3))
                Text("\(entry.battery.level)%")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(.white.opacity(0.5))
            }

            if let next = entry.events.first {
                HStack(spacing: 4) {
                    Circle()
                        .fill(eventColor(next.calendarColor))
                        .frame(width: 5, height: 5)
                    Text(next.title)
                        .font(.system(size: 10, weight: .medium))
                        .lineLimit(1)
                        .foregroundStyle(.white.opacity(0.5))
                }
            }
        }
        .containerBackground(for: .widget) {
            widgetBackground
        }
    }

    // MARK: - Helpers

    private var widgetBackground: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(hex: 0x0a5a8a),
                    Color(hex: 0x064a72),
                    Color(hex: 0x03304a),
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            RadialGradient(
                colors: [Color(hex: 0x78dcff).opacity(0.15), .clear],
                center: .topLeading,
                startRadius: 0,
                endRadius: 200
            )

            RadialGradient(
                colors: [Color(hex: 0x4facfe).opacity(0.08), .clear],
                center: .bottomTrailing,
                startRadius: 0,
                endRadius: 180
            )
        }
    }

    private func eventColor(_ color: CalendarEventColor) -> Color {
        switch color {
        case .red: return .red
        case .blue: return Color(hex: 0x4facfe)
        case .green: return .green
        case .yellow: return Color(hex: 0xffd93d)
        case .purple: return .purple
        case .orange: return .orange
        }
    }
}
