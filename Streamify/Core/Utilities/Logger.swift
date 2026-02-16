import Foundation
import os.log

enum Logger {

    private static let subsystem = Bundle.main.bundleIdentifier ?? "Streamify"

    static let network = OSLog(subsystem: subsystem, category: "Network")
    static let ui = OSLog(subsystem: subsystem, category: "UI")
    static let data = OSLog(subsystem: subsystem, category: "Data")

    static func debug(_ message: String, log: OSLog = .default) {
        #if DEBUG
        os_log("%{public}@", log: log, type: .debug, message)
        #endif
    }

    static func error(_ message: String, log: OSLog = .default) {
        os_log("%{public}@", log: log, type: .error, message)
    }
}
