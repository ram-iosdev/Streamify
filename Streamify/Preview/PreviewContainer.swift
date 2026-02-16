import SwiftUI
import SwiftData

struct PreviewContainer<Content: View>: View {

    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .modelContainer(SwiftDataStack.preview)
    }
}
