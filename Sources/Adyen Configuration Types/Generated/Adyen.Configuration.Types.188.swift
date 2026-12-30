public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct USInternationalAchAddressRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.USInternationalAchAddressRequirement.TypeValue
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
            self.type = .usInternationalAchAddressRequirement
        }

        private init(type: Adyen.Configuration.USInternationalAchAddressRequirement.TypeValue, description: String?) {
            self.type = type
            self.description = description
        }
    }
}

extension Adyen.Configuration.USInternationalAchAddressRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.USInternationalAchAddressRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usInternationalAchAddressRequirement
    }
}
