import Foundation

enum JSONPlaceholderEndpoint {
    static let baseURL = URL(string: "https://jsonplaceholder.typicode.com")!

    static func users() -> URL {
        baseURL.appending(path: "users")
    }

    static func posts(userId: Int) -> URL {
        var components = URLComponents(url: baseURL.appending(path: "posts"), resolvingAgainstBaseURL: false)!
        components.queryItems = [URLQueryItem(name: "userId", value: String(userId))]
        return components.url!
    }

    static func comments(postId: Int) -> URL {
        var components = URLComponents(url: baseURL.appending(path: "comments"), resolvingAgainstBaseURL: false)!
        components.queryItems = [URLQueryItem(name: "postId", value: String(postId))]
        return components.url!
    }
}


