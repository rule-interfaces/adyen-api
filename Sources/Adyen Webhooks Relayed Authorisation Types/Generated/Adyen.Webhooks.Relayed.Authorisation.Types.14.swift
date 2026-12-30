import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorisationDecisionResponse: Hashable, Sendable, JSON.Coded {
        public var status: Adyen.Webhooks.Relayed.Authorisation.AuthorisationDecisionResponse.Status
        @Named("refusalReason")
        public var refusalReason: String?

        public init(status: Adyen.Webhooks.Relayed.Authorisation.AuthorisationDecisionResponse.Status, refusalReason: String? = nil) {
            self.status = status
            self.refusalReason = refusalReason
        }
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.AuthorisationDecisionResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Authorised": .authorised
            case "Refused": .refused
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorised: "Authorised"
        case .refused: "Refused"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.AuthorisationDecisionResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorised
        case refused
        case other(String)
    }
}
