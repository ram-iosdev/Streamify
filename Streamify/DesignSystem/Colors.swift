import SwiftUI

enum StreamifyColors {

    // MARK: - Brand
    static let primaryRed = Color(hex: "#D22F26")
    static let primaryRedDark = Color(hex: "#B1060F")

    // MARK: - Backgrounds
    static let background = Color.black
    static let surface = Color(hex: "#191919")
    static let surfaceElevated = Color(hex: "#232323")

    // MARK: - Text
    static let textPrimary = Color.white
    static let textSecondary = Color(hex: "#B2B2B2")
    static let textMuted = Color(hex: "#737373")

    // MARK: - States
    static let divider = Color(hex: "#323232")
    static let error = Color.red
    static let success = Color.green
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255

        self.init(red: r, green: g, blue: b)
    }
}
