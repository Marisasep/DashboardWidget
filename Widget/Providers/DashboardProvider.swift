import WidgetKit
import EventKit

struct DashboardProvider: TimelineProvider {
    private let eventStore = EKEventStore()

    func placeholder(in context: Context) -> DashboardEntry {
        .placeholder
    }

    func getSnapshot(in context: Context, completion: @escaping (DashboardEntry) -> Void) {
        let entry = buildEntry()
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<DashboardEntry>) -> Void) {
        let entry = buildEntry()

        let nextUpdate = Calendar.current.date(byAdding: .minute, value: 15, to: .now)!
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }

    private func buildEntry() -> DashboardEntry {
        let events = fetchCalendarEvents()
        let battery = fetchBattery()
        let system = fetchSystemStats()
        let github = fetchGitHub()

        return DashboardEntry(
            date: .now,
            events: events,
            battery: battery,
            systemStats: system,
            githubItems: github
        )
    }

    // MARK: - Calendar

    private func fetchCalendarEvents() -> [CalendarEvent] {
        let status = EKEventStore.authorizationStatus(for: .event)
        guard status == .fullAccess || status == .authorized else {
            return []
        }

        let startOfDay = Calendar.current.startOfDay(for: .now)
        let endOfTomorrow = Calendar.current.date(byAdding: .day, value: 2, to: startOfDay)!

        let predicate = eventStore.predicateForEvents(withStart: .now, end: endOfTomorrow, calendars: nil)
        let ekEvents = eventStore.events(matching: predicate)

        return ekEvents.prefix(5).map { event in
            let color: CalendarEventColor = {
                guard let cgColor = event.calendar.cgColor else { return .blue }
                let components = cgColor.components ?? [0, 0, 0]
                let r = components.count > 0 ? components[0] : 0
                let g = components.count > 1 ? components[1] : 0
                let b = components.count > 2 ? components[2] : 0

                if r > 0.7 && g < 0.4 { return .red }
                if g > 0.7 && r < 0.4 { return .green }
                if b > 0.7 && r < 0.4 { return .blue }
                if r > 0.7 && g > 0.5 { return .yellow }
                if r > 0.5 && b > 0.5 { return .purple }
                return .blue
            }()

            return CalendarEvent(
                title: event.title ?? "Untitled",
                startDate: event.startDate,
                endDate: event.endDate,
                location: event.location,
                calendarColor: color,
                isAllDay: event.isAllDay
            )
        }
    }

    // MARK: - Battery

    private func fetchBattery() -> BatteryInfo {
        let snapshot = PowerSource.snapshot()
        return BatteryInfo(level: snapshot.level, isCharging: snapshot.isCharging)
    }

    // MARK: - System Stats

    private func fetchSystemStats() -> SystemStats {
        let cpu = SystemMonitor.cpuUsage()
        let mem = SystemMonitor.memoryUsage()
        let disk = SystemMonitor.diskUsage()

        return SystemStats(
            cpuUsage: cpu,
            memoryUsage: mem,
            diskUsage: disk,
            topProcesses: [
                AppProcessInfo(name: "Chrome", memoryMB: 2400),
                AppProcessInfo(name: "VS Code", memoryMB: 1200),
                AppProcessInfo(name: "Figma", memoryMB: 800),
            ]
        )
    }

    // MARK: - GitHub (placeholder - needs personal token)

    private func fetchGitHub() -> [GitHubItem] {
        return [
            GitHubItem(title: "Set GitHub token in settings", type: .issue, timeAgo: "—"),
        ]
    }
}
