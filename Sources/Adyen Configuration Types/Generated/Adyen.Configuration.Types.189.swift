public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct USInternationalAchPriorityRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.USInternationalAchPriorityRequirement.TypeValue
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
            self.type = .usInternationalAchPriorityRequirement
        }

        private init(type: Adyen.Configuration.USInternationalAchPriorityRequirement.TypeValue, description: String?) {
            self.type = type
            self.description = description
        }
    }
}

extension Adyen.Configuration.USInternationalAchPriorityRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.USInternationalAchPriorityRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usInternationalAchPriorityRequirement
    }
}
