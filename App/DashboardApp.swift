import SwiftUI

@main
struct DashboardApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "widget.large")
                .font(.system(size: 48))
                .foregroundStyle(.secondary)

            Text("Dashboard Widget")
                .font(.title2.bold())

            Text("เพิ่ม Widget ได้ที่ Notification Center\nคลิกขวาที่ Desktop → Edit Widgets")
                .font(.callout)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(40)
        .frame(minWidth: 400, minHeight: 300)
    }
}
