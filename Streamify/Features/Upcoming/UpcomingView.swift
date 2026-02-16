import SwiftUI

struct UpcomingView: View {

    @State private var viewModel: UpcomingViewModel

    init(viewModel: UpcomingViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            StreamifyColors.background
                .ignoresSafeArea()

            content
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
            ProgressView()
                .padding(.top, 40)

        case .failed(let message):
            Text(message)
                .foregroundColor(.red)
                .padding()

        case .loaded:
            VerticalList(titles: viewModel.movies)
        }
    }
}

#Preview {
    UpcomingView(
        viewModel: UpcomingViewModel(
            movieService: MovieService()
        )
    )
}
