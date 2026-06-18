import SwiftUI

struct GitHubView: View {
    let items: [GitHubItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            WidgetLabel(icon: "chevron.left.forwardslash.chevron.right", text: "GitHub Activity")

            ForEach(items) { item in
                HStack(spacing: 8) {
                    itemIcon(item.type)
                        .frame(width: 22, height: 22)
                        .background(iconBackground(item.type))
                        .clipShape(RoundedRectangle(cornerRadius: 6))

                    Text(item.title)
                        .font(.system(size: 11, weight: .medium))
                        .lineLimit(1)

                    Spacer()

                    Text(item.timeAgo)
                        .font(.system(size: 9))
                        .foregroundStyle(.white.opacity(0.25))
                }
                .glassChip()
            }
        }
    }

    @ViewBuilder
    private func itemIcon(_ type: GitHubItemType) -> some View {
        switch type {
        case .pr:
            Image(systemName: "arrow.triangle.pull")
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(Color(hex: 0x34d399))
        case .issue:
            Image(systemName: "exclamationmark.circle")
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(Color(hex: 0x3b82f6))
        case .review:
            Image(systemName: "eye")
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(Color(hex: 0xfbbf24))
        case .merged:
            Image(systemName: "arrow.triangle.merge")
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(Color(hex: 0x8b5cf6))
        }
    }

    private func iconBackground(_ type: GitHubItemType) -> Color {
        switch type {
        case .pr: return Color(hex: 0x34d399).opacity(0.12)
        case .issue: return Color(hex: 0x3b82f6).opacity(0.12)
        case .review: return Color(hex: 0xfbbf24).opacity(0.12)
        case .merged: return Color(hex: 0x8b5cf6).opacity(0.12)
        }
    }
}
