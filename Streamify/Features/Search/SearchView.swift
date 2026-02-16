import SwiftUI

struct SearchView: View {

    @State private var viewModel: SearchViewModel

    init(viewModel: SearchViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            StreamifyColors.background
                .ignoresSafeArea()

            VStack(spacing: StreamifySpacing.md) {

                NetflixSearchBar(text: $viewModel.query)

                content
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .task(id: viewModel.query) {
            if !ProcessInfo.isPreview {
                await debounceSearch()
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {

        case .idle:
            Spacer()

        case .loading:
            ProgressView()
                .padding(.top, 40)

        case .failed(let message):
            Text(message)
                .foregroundColor(.red)
                .padding()

        case .loaded:
            VerticalList(titles: viewModel.results)
        }
    }

    // MARK: - Debounce
    private func debounceSearch() async {
        try? await Task.sleep(for: .milliseconds(400))
        if !Task.isCancelled {
            await viewModel.search()
        }
    }
}

#Preview {
    SearchView(
        viewModel: SearchViewModel(
            movieService: MovieService()
        )
    )
}
