import SwiftUI
import WidgetKit

struct ClockView: View {
    let date: Date

    private var thaiDay: String {
        let days = ["อาทิตย์","จันทร์","อังคาร","พุธ","พฤหัสบดี","ศุกร์","เสาร์"]
        let weekday = Calendar.current.component(.weekday, from: date)
        return days[weekday - 1]
    }

    private var thaiMonth: String {
        let months = ["มกราคม","กุมภาพันธ์","มีนาคม","เมษายน","พฤษภาคม","มิถุนายน",
                      "กรกฎาคม","สิงหาคม","กันยายน","ตุลาคม","พฤศจิกายน","ธันวาคม"]
        let month = Calendar.current.component(.month, from: date)
        return months[month - 1]
    }

    private var buddhistYear: Int {
        Calendar.current.component(.year, from: date) + 543
    }

    private var weekNumber: Int {
        Calendar.current.component(.weekOfYear, from: date)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            WidgetLabel(icon: "clock.fill", text: "นาฬิกา")

            HStack(alignment: .lastTextBaseline, spacing: 2) {
                Text(date, style: .time)
                    .font(.system(size: 44, weight: .heavy, design: .rounded))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.white, Color(hex: 0x78dcff)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }

            let day = Calendar.current.component(.day, from: date)
            Text("วัน\(thaiDay)ที่ \(day) \(thaiMonth)")
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(.white.opacity(0.7))

            Text("พ.ศ. \(buddhistYear) · สัปดาห์ที่ \(weekNumber)")
                .font(.system(size: 11))
                .foregroundStyle(.white.opacity(0.3))

            AccentLine()
                .padding(.top, 4)
        }
    }
}
