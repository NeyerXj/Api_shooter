import Foundation
import Combine

@MainActor
final class PostsViewModel: ObservableObject {
    @Published private(set) var users: [User] = []
    @Published private(set) var posts: [Post] = []
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?
    @Published var selectedUser: User? {
        didSet {
            guard let selectedUser else { return }
            Task { await loadPosts(userId: selectedUser.id) }
        }
    }

    private let service: JSONPlaceholderServiceProtocol
    private let defaultUserId: Int

    nonisolated init(service: JSONPlaceholderServiceProtocol = JSONPlaceholderService(), defaultUserId: Int = 1) {
        self.service = service
        self.defaultUserId = defaultUserId
    }

    func loadInitial() async {
        if isLoading { return }
        isLoading = true
        errorMessage = nil
        do {
            let loadedUsers = try await service.users()
            users = loadedUsers
            let initial = loadedUsers.first(where: { $0.id == defaultUserId }) ?? loadedUsers.first
            if selectedUser?.id != initial?.id {
                selectedUser = initial
            } else if let userId = selectedUser?.id {
                await loadPosts(userId: userId)
            }
        } catch {
            errorMessage = "Cannot load users"
        }
        isLoading = false
    }

    func selectUser(_ user: User) {
        if selectedUser?.id == user.id { return }
        selectedUser = user
    }

    private func loadPosts(userId: Int) async {
        isLoading = true
        errorMessage = nil
        do {
            posts = try await service.posts(userId: userId)
        } catch {
            errorMessage = "Cannot load posts"
            posts = []
        }
        isLoading = false
    }
}


