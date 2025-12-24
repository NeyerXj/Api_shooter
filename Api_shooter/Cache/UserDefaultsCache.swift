import Foundation

final class UserDefaultsCache {
    private struct Entry: Codable {
        let savedAt: Date
        let payload: Data
    }

    private let userDefaults: UserDefaults
    private let encoder: JSONEncoder
    private let decoder: JSONDecoder

    init(userDefaults: UserDefaults = .standard, encoder: JSONEncoder = JSONEncoder(), decoder: JSONDecoder = JSONDecoder()) {
        self.userDefaults = userDefaults
        self.encoder = encoder
        self.decoder = decoder
    }

    func load<T: Decodable>(_ type: T.Type, key: String, maxAge: TimeInterval?) -> T? {
        guard let raw = userDefaults.data(forKey: key) else { return nil }
        guard let entry = try? decoder.decode(Entry.self, from: raw) else { return nil }
        if let maxAge, Date().timeIntervalSince(entry.savedAt) > maxAge {
            return nil
        }
        return try? decoder.decode(T.self, from: entry.payload)
    }

    func save<T: Encodable>(_ value: T, key: String) {
        guard let payload = try? encoder.encode(value) else { return }
        let entry = Entry(savedAt: Date(), payload: payload)
        guard let raw = try? encoder.encode(entry) else { return }
        userDefaults.set(raw, forKey: key)
    }
}


