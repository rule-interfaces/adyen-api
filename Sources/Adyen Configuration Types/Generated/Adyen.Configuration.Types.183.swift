public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountNonZeroDecimalsRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.AmountNonZeroDecimalsRequirement.TypeValue
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
            self.type = .amountNonZeroDecimalsRequirement
        }

        private init(type: Adyen.Configuration.AmountNonZeroDecimalsRequirement.TypeValue, description: String?) {
            self.type = type
            self.description = description
        }
    }
}

extension Adyen.Configuration.AmountNonZeroDecimalsRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.AmountNonZeroDecimalsRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amountNonZeroDecimalsRequirement
    }
}
