import SwiftUI
import SwiftData

struct RootTabView: View {

    private let env = AppEnvironment.shared
    @Environment(\.modelContext) private var context

    var body: some View {

        NavigationStack {

            TabView {

                // HOME
                HomeView(
                    viewModel: HomeViewModel(
                        movieService: env.movieService,
                        youtubeService: env.youtubeService
                    )
                )
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

                // UPCOMING
                UpcomingView(
                    viewModel: UpcomingViewModel(
                        movieService: env.movieService
                    )
                )
                .tabItem {
                    Label("Upcoming", systemImage: "play.circle.fill")
                }

                // SEARCH
                SearchView(
                    viewModel: SearchViewModel(
                        movieService: env.movieService
                    )
                )
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
            }
            .tint(StreamifyColors.primaryRed)

            // ✅ THIS IS THE KEY
            .navigationDestination(for: Title.self) { title in
                TitleDetailView(
                    viewModel: TitleDetailViewModel(
                        title: title,
                        youtubeService: env.youtubeService,
                        movieService: env.movieService,
                        context: context
                    )
                )
            }
        }
    }
}
