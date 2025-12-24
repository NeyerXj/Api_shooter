import Foundation

struct User: Codable, Identifiable, Equatable {
    let id: Int
    let name: String
    let username: String?
}


