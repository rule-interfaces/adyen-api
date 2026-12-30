public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationDecision: Hashable, Sendable, JSON.Coded {
        public var status: Adyen.Webhooks.Authentication.AuthenticationDecision.Status

        public init(status: Adyen.Webhooks.Authentication.AuthenticationDecision.Status) {
            self.status = status
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationDecision.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "proceed": .proceed
            case "refused": .refused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .proceed: "proceed"
        case .refused: "refused"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Authentication.AuthenticationDecision {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case proceed
        case refused
        case other(String)
    }
}
