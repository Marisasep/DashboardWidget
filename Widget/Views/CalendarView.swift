import SwiftUI

struct CalendarView: View {
    let events: [CalendarEvent]
    let currentDate: Date

    private var todayEvents: [CalendarEvent] {
        events.filter { Calendar.current.isDateInToday($0.startDate) }
    }

    private var tomorrowEvents: [CalendarEvent] {
        events.filter { Calendar.current.isDateInTomorrow($0.startDate) }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            WidgetLabel(icon: "calendar", text: "นัดหมายวันนี้")

            if events.isEmpty {
                HStack {
                    Spacer()
                    VStack(spacing: 6) {
                        Image(systemName: "calendar.badge.checkmark")
                            .font(.title2)
                            .foregroundStyle(.white.opacity(0.2))
                        Text("ไม่มีนัดหมาย")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.3))
                    }
                    .padding(.vertical, 12)
                    Spacer()
                }
            } else {
                ForEach(todayEvents) { event in
                    EventRow(event: event, currentDate: currentDate)
                        .glassChip()
                }

                if !tomorrowEvents.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("พรุ่งนี้")
                            .font(.system(size: 9, weight: .bold))
                            .textCase(.uppercase)
                            .tracking(1.5)
                            .foregroundStyle(.white.opacity(0.25))
                            .padding(.top, 4)

                        ForEach(tomorrowEvents) { event in
                            EventRow(event: event, currentDate: currentDate)
                                .glassChip()
                        }
                    }
                }
            }
        }
    }
}

struct EventRow: View {
    let event: CalendarEvent
    let currentDate: Date

    private var barColor: Color {
        switch event.calendarColor {
        case .red: return .red
        case .blue: return Color(hex: 0x4facfe)
        case .green: return .green
        case .yellow: return Color(hex: 0xffd93d)
        case .purple: return .purple
        case .orange: return .orange
        }
    }

    private var minutesUntil: Int {
        Int(event.startDate.timeIntervalSince(currentDate) / 60)
    }

    var body: some View {
        HStack(spacing: 10) {
            EventBar(color: barColor)

            VStack(alignment: .leading, spacing: 2) {
                Text(event.title)
                    .font(.system(size: 12, weight: .medium))
                    .lineLimit(1)

                if let location = event.location {
                    HStack(spacing: 3) {
                        Image(systemName: "mappin")
                            .font(.system(size: 8))
                            .opacity(0.5)
                        Text(location)
                            .font(.system(size: 10))
                    }
                    .foregroundStyle(.white.opacity(0.35))
                }

                if minutesUntil > 0 && minutesUntil <= 60 {
                    Text("อีก \(minutesUntil) นาที")
                        .font(.system(size: 8, weight: .bold))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Color.red.opacity(0.15))
                        .foregroundStyle(.red)
                        .clipShape(Capsule())
                }
            }

            Spacer()

            if !event.isAllDay {
                Text(event.startDate, style: .time)
                    .font(.system(size: 11, weight: .bold))
                    .monospacedDigit()
                    .foregroundStyle(.white.opacity(0.5))
            } else {
                Text("ทั้งวัน")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(.white.opacity(0.4))
            }
        }
    }
}
