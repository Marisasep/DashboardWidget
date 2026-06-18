import SwiftUI
import WidgetKit

@main
struct DashboardWidgetBundle: WidgetBundle {
    var body: some Widget {
        DashboardWidget()
    }
}

struct DashboardWidget: Widget {
    let kind = "DashboardWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DashboardProvider()) { entry in
            DashboardWidgetView(entry: entry)
        }
        .configurationDisplayName("Dashboard")
        .description("นาฬิกา ปฏิทิน แบตเตอรี่ สภาพอากาศ")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge, .systemExtraLarge])
    }
}
