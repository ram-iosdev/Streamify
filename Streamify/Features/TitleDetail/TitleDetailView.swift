import SwiftUI
import SwiftData

struct TitleDetailView: View {

    @State private var viewModel: TitleDetailViewModel
    @Environment(\.modelContext) private var context

    init(viewModel: TitleDetailViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            StreamifyColors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {

                    trailerSection

                    titleSection

                    overviewSection

                    similarSection
                }
                .padding(.bottom, 40)
            }
        }
        .task(id: viewModel.title.id) {
            if !ProcessInfo.isPreview {
                await viewModel.load()
            }
        }
    }

    // MARK: - Trailer
    @ViewBuilder
    private var trailerSection: some View {
        switch viewModel.state {

        case .idle, .loading:
            ProgressView()
                .frame(height: 220)

        case .loaded:
            if let trailerId = viewModel.trailerId, !trailerId.isEmpty {
                YoutubePlayerView(
                    videoId: trailerId,
                    isMuted: false,
                    isPlaying: true,
                    onProgress: { progress in
                        viewModel.updateProgress(progress)
                    }
                )
                .frame(height: 220)
            } else {
                Color.black.opacity(0.3)
                    .frame(height: 220)
            }

        case .failed:
            Color.black.opacity(0.3)
                .frame(height: 220)
        }
    }

    // MARK: - Title

    private var titleSection: some View {
        Text(viewModel.title.displayTitle)
            .font(.title.bold())
            .foregroundColor(.white)
            .padding(.horizontal)
    }

    // MARK: - Overview

    private var overviewSection: some View {
        Text(viewModel.title.overview ?? "No description available.")
            .foregroundColor(.secondary)
            .padding(.horizontal)
    }

    // MARK: - Similar Titles

    @ViewBuilder
    private var similarSection: some View {
        if !viewModel.similar.isEmpty {
            HorizontalRow(
                title: "More Like This",
                items: viewModel.similar
            )
        }
    }
}

#Preview {
    TitleDetailView(
        viewModel: TitleDetailViewModel(
            title: MockTitles.single,
            youtubeService: YoutubeService(),
            movieService: MovieService(),
            context: SwiftDataStack.preview.mainContext
        )
    )
    .modelContainer(SwiftDataStack.preview)
}
