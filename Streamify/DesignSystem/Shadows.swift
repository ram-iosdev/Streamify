import SwiftUI

enum StreamifyShadow {

    static let soft = Shadow(
        color: Color.black.opacity(0.3),
        radius: 6,
        x: 0,
        y: 4
    )

    static let card = Shadow(
        color: Color.black.opacity(0.5),
        radius: 10,
        x: 0,
        y: 6
    )
}

struct Shadow {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}
