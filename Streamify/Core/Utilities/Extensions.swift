import Foundation
import SwiftUI
import UIKit

// MARK: - Optional Helpers
extension Optional where Wrapped == String {
    var orEmpty: String { self ?? "" }
}

// MARK: - URL Helpers
extension URL {
    static func safe(_ string: String?) -> URL? {
        guard let string, !string.isEmpty else { return nil }
        return URL(string: string)
    }
}

// MARK: - View Styling
extension View {

    func cardStyle(
        radius: CGFloat = AppConstants.cornerRadius,
        shadow: Bool = true
    ) -> some View {
        self
            .cornerRadius(radius)
            .if(shadow) {
                $0.shadow(color: .black.opacity(0.4), radius: 6, y: 4)
            }
    }

    func hideKeyboard() {
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }
}

// MARK: - Conditional Modifier
extension View {

    @ViewBuilder
    func `if`<Content: View>(
        _ condition: Bool,
        transform: (Self) -> Content
    ) -> some View {
        condition ? transform(self) as! Self : self
    }
}

// MARK: - Animation Helpers
extension Animation {
    static let defaultEase =
        Animation.easeInOut(duration: AppConstants.defaultAnimationDuration)
}

// MARK: - Debounce Utility (Swift 6 CORRECT)
enum Debouncer {

    @discardableResult
    static func debounce(
        seconds: Double,
        action: @escaping @Sendable () async -> Void
    ) -> Task<Void, Never> {

        Task<Void, Never> {
            try? await Task.sleep(
                nanoseconds: UInt64(seconds * 1_000_000_000)
            )
            await action()
        }
    }
}
