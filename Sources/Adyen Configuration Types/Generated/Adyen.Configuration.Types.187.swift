public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct USInstantPayoutAddressRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.USInstantPayoutAddressRequirement.TypeValue
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
            self.type = .usInstantPayoutAddressRequirement
        }

        private init(type: Adyen.Configuration.USInstantPayoutAddressRequirement.TypeValue, description: String?) {
            self.type = type
            self.description = description
        }
    }
}

extension Adyen.Configuration.USInstantPayoutAddressRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.USInstantPayoutAddressRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usInstantPayoutAddressRequirement
    }
}
