import Foundation
import Combine

@MainActor
final class CommentsViewModel: ObservableObject {
    @Published private(set) var comments: [Comment] = []
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?

    private let postId: Int
    private let service: JSONPlaceholderServiceProtocol

    nonisolated init(postId: Int, service: JSONPlaceholderServiceProtocol = JSONPlaceholderService()) {
        self.postId = postId
        self.service = service
    }

    func load() async {
        if isLoading { return }
        isLoading = true
        errorMessage = nil
        do {
            comments = try await service.comments(postId: postId)
        } catch {
            errorMessage = "Cannot load comments"
            comments = []
        }
        isLoading = false
    }
}


