public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountMinMaxRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.AmountMinMaxRequirement.TypeValue
        public var description: String?
        public var max: Int64?
        public var min: Int64?

        public init(description: String? = nil, max: Int64? = nil, min: Int64? = nil) {
            self.description = description
            self.max = max
            self.min = min
            self.type = .amountMinMaxRequirement
        }

        private init(type: Adyen.Configuration.AmountMinMaxRequirement.TypeValue, description: String?, max: Int64?, min: Int64?) {
            self.type = type
            self.description = description
            self.max = max
            self.min = min
        }
    }
}

extension Adyen.Configuration.AmountMinMaxRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.AmountMinMaxRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amountMinMaxRequirement
    }
}
