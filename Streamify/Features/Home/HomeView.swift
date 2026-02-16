import SwiftUI

struct HomeView: View {

    @State private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            StreamifyColors.background
                .ignoresSafeArea()

            ScrollView {
                LazyVStack(spacing: StreamifySpacing.lg) {
                    content
                }
                .frame(maxWidth: .infinity)
            }
        }
        .task {
            if !ProcessInfo.isPreview {
                await viewModel.load()
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {

        case .idle, .loading:
            VStack {
                Spacer(minLength: 200)
                ProgressView()
                    .scaleEffect(1.4)
                Spacer()
            }
            .frame(maxWidth: .infinity)

        case .failed(let message):
            Text(message)
                .foregroundColor(.red)
                .padding()

        case .loaded:
            VStack(spacing: StreamifySpacing.lg) {

                if let hero = viewModel.hero {
                    HeroBanner(
                        title: hero,
                        trailerId: viewModel.heroTrailerId
                    )
                }

                HorizontalRow(
                    title: "Trending Movies",
                    items: viewModel.trendingMovies
                )

                HorizontalRow(
                    title: "Trending TV",
                    items: viewModel.trendingTV
                )

                HorizontalRow(
                    title: "Top Rated Movies",
                    items: viewModel.topRatedMovies
                )

                HorizontalRow(
                    title: "Top Rated TV",
                    items: viewModel.topRatedTV
                )
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    HomeView(
        viewModel: HomeViewModel(
            movieService: MovieService(),
            youtubeService: YoutubeService()
        )
    )
}
