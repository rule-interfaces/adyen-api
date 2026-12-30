public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebDataExemption: Hashable, Sendable, JSON.Coded {
        public var reason: Adyen.Legal.Entity.WebDataExemption.Reason?

        public init(reason: Adyen.Legal.Entity.WebDataExemption.Reason? = nil) {
            self.reason = reason
        }
    }
}

extension Adyen.Legal.Entity.WebDataExemption.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "noOnlinePresence": .noOnlinePresence
            case "notCollectedDuringOnboarding": .notCollectedDuringOnboarding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noOnlinePresence: "noOnlinePresence"
        case .notCollectedDuringOnboarding: "notCollectedDuringOnboarding"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.WebDataExemption {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noOnlinePresence
        case notCollectedDuringOnboarding
        case other(String)
    }
}
