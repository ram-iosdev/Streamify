import Foundation

extension ProcessInfo {

    /// True when running inside Xcode SwiftUI Preview
    static var isPreview: Bool {
        processInfo.environment["XCODE_RUNNING_FOR_PREVIEWS"] == "1"
    }
}
