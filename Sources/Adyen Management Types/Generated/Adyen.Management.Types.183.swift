import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreAuthorization: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("excludedFundingSources")
        public var excludedFundingSources: [Adyen.Management.PreAuthorization.ExcludedFundingSources]?

        public init(enabled: Bool? = nil, excludedFundingSources: [Adyen.Management.PreAuthorization.ExcludedFundingSources]? = nil) {
            self.enabled = enabled
            self.excludedFundingSources = excludedFundingSources
        }
    }
}

extension Adyen.Management.PreAuthorization.ExcludedFundingSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "debit": .debit
            case "prepaid": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .debit: "debit"
        case .prepaid: "prepaid"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.PreAuthorization {
    public enum ExcludedFundingSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case debit
        case prepaid
        case other(String)
    }
}
