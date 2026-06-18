import WidgetKit
import Foundation

struct DashboardEntry: TimelineEntry {
    let date: Date
    let events: [CalendarEvent]
    let battery: BatteryInfo
    let systemStats: SystemStats
    let githubItems: [GitHubItem]
}

struct CalendarEvent: Identifiable {
    let id = UUID()
    let title: String
    let startDate: Date
    let endDate: Date
    let location: String?
    let calendarColor: CalendarEventColor
    let isAllDay: Bool
}

enum CalendarEventColor: String {
    case red, blue, green, yellow, purple, orange
}

struct BatteryInfo {
    let level: Int
    let isCharging: Bool
}

struct SystemStats {
    let cpuUsage: Double
    let memoryUsage: Double
    let diskUsage: Double
    let topProcesses: [AppProcessInfo]
}

struct AppProcessInfo: Identifiable {
    let id = UUID()
    let name: String
    let memoryMB: Double
}

struct GitHubItem: Identifiable {
    let id = UUID()
    let title: String
    let type: GitHubItemType
    let timeAgo: String
}

enum GitHubItemType {
    case pr, issue, review, merged
}

extension DashboardEntry {
    static var placeholder: DashboardEntry {
        DashboardEntry(
            date: .now,
            events: [
                CalendarEvent(title: "ประชุมทีม", startDate: .now.addingTimeInterval(1800), endDate: .now.addingTimeInterval(3600), location: "Google Meet", calendarColor: .red, isAllDay: false),
                CalendarEvent(title: "Review PR", startDate: .now.addingTimeInterval(7200), endDate: .now.addingTimeInterval(9000), location: nil, calendarColor: .blue, isAllDay: false),
            ],
            battery: BatteryInfo(level: 78, isCharging: true),
            systemStats: SystemStats(cpuUsage: 0.65, memoryUsage: 0.81, diskUsage: 0.43, topProcesses: [
                AppProcessInfo(name: "Chrome", memoryMB: 2400),
                AppProcessInfo(name: "VS Code", memoryMB: 1200),
                AppProcessInfo(name: "Figma", memoryMB: 800),
            ]),
            githubItems: [
                GitHubItem(title: "feat: payment gateway", type: .pr, timeAgo: "2h"),
                GitHubItem(title: "auth refactor review", type: .review, timeAgo: "4h"),
                GitHubItem(title: "login timeout bug", type: .issue, timeAgo: "6h"),
            ]
        )
    }
}
