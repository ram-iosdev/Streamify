import SwiftUI
import SwiftData

@main
struct StreamifyApp: App {

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .modelContainer(SwiftDataStack.shared)
        }
    }
}
