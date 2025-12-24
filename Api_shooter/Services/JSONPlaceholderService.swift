import Foundation

protocol JSONPlaceholderServiceProtocol {
    func users() async throws -> [User]
    func posts(userId: Int) async throws -> [Post]
    func comments(postId: Int) async throws -> [Comment]
}

final class JSONPlaceholderService: JSONPlaceholderServiceProtocol {
    private let api: APIClientProtocol
    private let cache: UserDefaultsCache
    private let maxAge: TimeInterval

    init(api: APIClientProtocol = APIClient(), cache: UserDefaultsCache = UserDefaultsCache(), maxAge: TimeInterval = 6 * 60 * 60) {
        self.api = api
        self.cache = cache
        self.maxAge = maxAge
    }

    func users() async throws -> [User] {
        let key = "users_v1"
        if let cached: [User] = cache.load([User].self, key: key, maxAge: maxAge) {
            return cached
        }
        do {
            let fresh = try await api.fetch([User].self, from: JSONPlaceholderEndpoint.users())
            cache.save(fresh, key: key)
            return fresh
        } catch {
            if let stale: [User] = cache.load([User].self, key: key, maxAge: nil) {
                return stale
            }
            throw error
        }
    }

    func posts(userId: Int) async throws -> [Post] {
        let key = "posts_user_\(userId)_v1"
        if let cached: [Post] = cache.load([Post].self, key: key, maxAge: maxAge) {
            return cached
        }
        do {
            let fresh = try await api.fetch([Post].self, from: JSONPlaceholderEndpoint.posts(userId: userId))
            cache.save(fresh, key: key)
            return fresh
        } catch {
            if let stale: [Post] = cache.load([Post].self, key: key, maxAge: nil) {
                return stale
            }
            throw error
        }
    }

    func comments(postId: Int) async throws -> [Comment] {
        let key = "comments_post_\(postId)_v1"
        if let cached: [Comment] = cache.load([Comment].self, key: key, maxAge: maxAge) {
            return cached
        }
        do {
            let fresh = try await api.fetch([Comment].self, from: JSONPlaceholderEndpoint.comments(postId: postId))
            cache.save(fresh, key: key)
            return fresh
        } catch {
            if let stale: [Comment] = cache.load([Comment].self, key: key, maxAge: nil) {
                return stale
            }
            throw error
        }
    }
}


