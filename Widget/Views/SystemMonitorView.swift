import SwiftUI

struct SystemMonitorView: View {
    let stats: SystemStats

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            WidgetLabel(icon: "desktopcomputer", text: "System Monitor")

            HStack(spacing: 8) {
                GaugeRing(value: stats.cpuUsage, color: Color(hex: 0x78dcff), label: "CPU")
                    .glassInset()
                GaugeRing(value: stats.memoryUsage, color: Color(hex: 0x4facfe), label: "RAM")
                    .glassInset()
                GaugeRing(value: stats.diskUsage, color: Color(hex: 0x34d399), label: "Disk")
                    .glassInset()
            }

            VStack(spacing: 4) {
                WidgetLabel(icon: "chart.bar.fill", text: "Top Processes")

                ForEach(stats.topProcesses) { proc in
                    ProcessRow(process: proc, maxMem: stats.topProcesses.first?.memoryMB ?? 1)
                        .glassChip()
                }
            }
        }
    }
}

struct ProcessRow: View {
    let process: AppProcessInfo
    let maxMem: Double

    var body: some View {
        HStack(spacing: 8) {
            Text(process.name)
                .font(.system(size: 11, weight: .medium))

            Spacer()

            GeometryReader { geo in
                Capsule()
                    .fill(.white.opacity(0.05))
                    .overlay(alignment: .leading) {
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [Color(hex: 0x78dcff), Color(hex: 0x4facfe)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: geo.size.width * (process.memoryMB / maxMem))
                    }
            }
            .frame(width: 50, height: 4)

            Text(String(format: "%.1f GB", process.memoryMB / 1000))
                .font(.system(size: 9, weight: .medium, design: .monospaced))
                .foregroundStyle(.white.opacity(0.35))
                .frame(minWidth: 34, alignment: .trailing)
        }
    }
}
