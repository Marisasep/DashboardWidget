import Foundation
import IOKit.ps

struct PowerSourceSnapshot {
    let level: Int
    let isCharging: Bool
}

enum PowerSource {
    static func snapshot() -> PowerSourceSnapshot {
        let info = IOPSCopyPowerSourcesInfo().takeRetainedValue()
        let sources = IOPSCopyPowerSourcesList(info).takeRetainedValue() as [CFTypeRef]

        guard let source = sources.first,
              let desc = IOPSGetPowerSourceDescription(info, source).takeUnretainedValue() as? [String: Any] else {
            return PowerSourceSnapshot(level: 100, isCharging: false)
        }

        let level = desc[kIOPSCurrentCapacityKey] as? Int ?? 100
        let isCharging = (desc[kIOPSIsChargingKey] as? Bool) ?? false

        return PowerSourceSnapshot(level: level, isCharging: isCharging)
    }
}
