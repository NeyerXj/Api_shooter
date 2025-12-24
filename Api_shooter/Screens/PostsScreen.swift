import SwiftUI
import UIKit

struct PostsScreen: View {
    @StateObject private var viewModel: PostsViewModel
    @State private var isUsersPresented: Bool = false

    init(viewModel: PostsViewModel = PostsViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                content
            }
            .navigationTitle(viewModel.selectedUser?.name ?? "")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isUsersPresented = true
                    } label: {
                        userIcon
                    }
                    .accessibilityLabel("Выбрать пользователя")
                }
            }
            .sheet(isPresented: $isUsersPresented) {
                UsersScreen(
                    users: viewModel.users,
                    selectedUserId: viewModel.selectedUser?.id,
                    onSelect: { user in
                        viewModel.selectUser(user)
                        isUsersPresented = false
                    }
                )
            }
            .task {
                await viewModel.loadInitial()
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading && viewModel.posts.isEmpty {
            ProgressView()
                .tint(.white)
        } else if let error = viewModel.errorMessage, viewModel.posts.isEmpty {
            VStack(spacing: 12) {
                Text(error)
                    .foregroundStyle(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                Button("Retry") {
                    Task { await viewModel.loadInitial() }
                }
                .buttonStyle(.borderedProminent)
                .tint(.white.opacity(0.15))
            }
            .padding(.horizontal, 24)
        } else {
            List {
                ForEach(viewModel.posts) { post in
                    NavigationLink {
                        CommentsScreen(post: post)
                    } label: {
                        PostRowView(post: post)
                    }
                    .listRowBackground(Color.black.opacity(0.2))
                }
            }
            .scrollContentBackground(.hidden)
            .listStyle(.plain)
            .refreshable {
                await viewModel.loadInitial()
            }
        }
    }

    private var userIcon: some View {
        Group {
            if let uiImage = UIImage(named: "usersIcon") {
                Image(uiImage: uiImage)
                    .renderingMode(.template)
            } else {
                Image(systemName: "person.2.fill")
            }
        }
        .foregroundStyle(.white.opacity(0.9))
    }
}

#Preview {
    PostsScreen()
        .preferredColorScheme(.dark)
}


