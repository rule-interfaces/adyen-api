import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartyIdentification2: Hashable, Sendable, JSON.Coded {
        @Named("fullName")
        public var fullName: String
        public var address: Adyen.Webhooks.Accounting.Address2?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var type: Adyen.Webhooks.Accounting.PartyIdentification2.TypeValue?

        public init(
            fullName: String,
            address: Adyen.Webhooks.Accounting.Address2? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            type: Adyen.Webhooks.Accounting.PartyIdentification2.TypeValue? = nil
        ) {
            self.fullName = fullName
            self.address = address
            self.firstName = firstName
            self.lastName = lastName
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Accounting.PartyIdentification2.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "organization": .organization
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .organization: "organization"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.PartyIdentification2 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case organization
        case unknown
        case other(String)
    }
}
