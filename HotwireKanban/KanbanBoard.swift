import Foundation

enum KanbanBoard {
    // Update this to choose which demo is run
    static let current: Environment = .remote

    enum Environment {
        case remote
        case local

        var url: URL {
            switch self {
            case .remote:
                return URL(string: "https://hotwire-native-demo.dev")!
            case .local:
                return URL(string: "http://localhost:3000")!
            }
        }
    }
}
