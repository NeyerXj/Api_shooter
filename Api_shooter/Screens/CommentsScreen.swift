import SwiftUI

struct CommentsScreen: View {
    let post: Post
    @StateObject private var viewModel: CommentsViewModel

    init(post: Post, viewModel: CommentsViewModel? = nil) {
        self.post = post
        _viewModel = StateObject(wrappedValue: viewModel ?? CommentsViewModel(postId: post.id))
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            content
        }
        .navigationTitle("Comments (\(viewModel.comments.count))")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.load()
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading && viewModel.comments.isEmpty {
            ProgressView()
                .tint(.white)
        } else if let error = viewModel.errorMessage, viewModel.comments.isEmpty {
            VStack(spacing: 12) {
                Text(error)
                    .foregroundStyle(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                Button("Retry") {
                    Task { await viewModel.load() }
                }
                .buttonStyle(.borderedProminent)
                .tint(.white.opacity(0.15))
            }
            .padding(.horizontal, 24)
        } else {
            List {
                ForEach(viewModel.comments) { comment in
                    CommentRowView(comment: comment)
                        .listRowBackground(Color.black.opacity(0.2))
                }
            }
            .scrollContentBackground(.hidden)
            .listStyle(.plain)
        }
    }
}

#Preview {
    NavigationStack {
        CommentsScreen(post: Post(userId: 1, id: 1, title: "Title", body: "Body"))
    }
    .preferredColorScheme(.dark)
}


