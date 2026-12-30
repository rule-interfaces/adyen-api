import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressRequirement: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Configuration.AddressRequirement.TypeValue
        public var description: String?
        @Named("requiredAddressFields")
        public var requiredAddressFields: [Adyen.Configuration.AddressRequirement.RequiredAddressFields]?

        public init(description: String? = nil, requiredAddressFields: [Adyen.Configuration.AddressRequirement.RequiredAddressFields]? = nil) {
            self.description = description
            self.requiredAddressFields = requiredAddressFields
            self.type = .addressRequirement
        }

        private init(type: Adyen.Configuration.AddressRequirement.TypeValue, description: String?, requiredAddressFields: [Adyen.Configuration.AddressRequirement.RequiredAddressFields]?) {
            self.type = type
            self.description = description
            self.requiredAddressFields = requiredAddressFields
        }
    }
}

extension Adyen.Configuration.AddressRequirement.RequiredAddressFields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "city": .city
            case "country": .country
            case "line1": .line1
            case "postalCode": .postalCode
            case "stateOrProvince": .stateOrProvince
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .city: "city"
        case .country: "country"
        case .line1: "line1"
        case .postalCode: "postalCode"
        case .stateOrProvince: "stateOrProvince"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.AddressRequirement.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.AddressRequirement {
    public enum RequiredAddressFields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case city
        case country
        case line1
        case postalCode
        case stateOrProvince
        case other(String)
    }
}

extension Adyen.Configuration.AddressRequirement {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addressRequirement
    }
}
