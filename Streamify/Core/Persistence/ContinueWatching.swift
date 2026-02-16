import SwiftData

@Model
final class ContinueWatching {

    @Attribute(.unique) var id: Int
    var progress: Double

    init(id: Int, progress: Double) {
        self.id = id
        self.progress = progress
    }
}
