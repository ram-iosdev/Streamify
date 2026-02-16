import SwiftData
import Foundation

enum SwiftDataStack {

    // MARK: - Main App Container
    static let shared: ModelContainer = {
        do {
            let schema = Schema([
                Title.self,
                MyListItem.self,
                ContinueWatching.self
            ])

            let configuration = ModelConfiguration(
                schema: schema,
                isStoredInMemoryOnly: false
            )

            return try ModelContainer(
                for: schema,
                configurations: [configuration]
            )
        } catch {
            fatalError("❌ Failed to create SwiftData container: \(error)")
        }
    }()

    // MARK: - Preview Container (NO crashes)
    static let preview: ModelContainer = {
        do {
            let schema = Schema([
                Title.self,
                MyListItem.self,
                ContinueWatching.self
            ])

            let configuration = ModelConfiguration(
                schema: schema,
                isStoredInMemoryOnly: true
            )

            let container = try ModelContainer(
                for: schema,
                configurations: [configuration]
            )

            // ✅ Seed preview data
            let context = container.mainContext

            // Titles
            MockTitles.trending.forEach {
                context.insert($0)
            }

            // Continue Watching (optional preview)
            context.insert(
                ContinueWatching(id: 101, progress: 0.35)
            )

            return container
        } catch {
            fatalError("❌ Failed to create Preview SwiftData container: \(error)")
        }
    }()
}
