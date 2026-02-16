import SwiftData

@Model
final class MyListItem {

    @Attribute(.unique) var id: Int

    init(id: Int) {
        self.id = id
    }
}
