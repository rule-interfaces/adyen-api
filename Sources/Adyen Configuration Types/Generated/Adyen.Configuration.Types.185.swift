import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IbanAccountIdentificationRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.IbanAccountIdentificationRequirement.TypeValue
        public var description: String?
        @Named("ibanPrefixes")
        public var ibanPrefixes: [String]?

        public init(description: String? = nil, ibanPrefixes: [String]? = nil) {
            self.description = description
            self.ibanPrefixes = ibanPrefixes
            self.type = .ibanAccountIdentificationRequirement
        }

        private init(type: Adyen.Configuration.IbanAccountIdentificationRequirement.TypeValue, description: String?, ibanPrefixes: [String]?) {
            self.type = type
            self.description = description
            self.ibanPrefixes = ibanPrefixes
        }
    }
}

extension Adyen.Configuration.IbanAccountIdentificationRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.IbanAccountIdentificationRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ibanAccountIdentificationRequirement
    }
}
