import Foundation

enum LoadState: Equatable {
    case idle
    case loading
    case loaded
    case failed(String)
}

enum Formatters {
    static func price(_ value: Double) -> String {
        value.formatted(.currency(code: "USD"))
    }

    static func compact(_ value: Int) -> String {
        value.formatted(.number.notation(.compactName))
    }

    static func rating(_ value: Double) -> String {
        value.formatted(.number.precision(.fractionLength(1)))
    }
}

enum Greeting {
    static func text(for date: Date = .now) -> String {
        let hour = Calendar.current.component(.hour, from: date)
        switch hour {
        case 5..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        case 17..<22: return "Good evening"
        default: return "Happy late-night reading"
        }
    }
}

enum PersistenceStore {
    static func load<T: Decodable>(_ type: T.Type, key: String, defaults: UserDefaults = .standard) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }

    static func save<T: Encodable>(_ value: T, key: String, defaults: UserDefaults = .standard) {
        guard let data = try? JSONEncoder().encode(value) else { return }
        defaults.set(data, forKey: key)
    }

    static func remove(key: String, defaults: UserDefaults = .standard) {
        defaults.removeObject(forKey: key)
    }
}
