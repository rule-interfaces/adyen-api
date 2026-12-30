import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        @Named("phoneCountryCode")
        public var phoneCountryCode: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("phoneType")
        public var phoneType: Adyen.Webhooks.Configuration.PhoneNumber.PhoneType?

        public init(phoneCountryCode: String? = nil, phoneNumber: String? = nil, phoneType: Adyen.Webhooks.Configuration.PhoneNumber.PhoneType? = nil) {
            self.phoneCountryCode = phoneCountryCode
            self.phoneNumber = phoneNumber
            self.phoneType = phoneType
        }
    }
}

extension Adyen.Webhooks.Configuration.PhoneNumber.PhoneType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Fax": .fax
            case "Landline": .landline
            case "Mobile": .mobile
            case "SIP": .sip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fax: "Fax"
        case .landline: "Landline"
        case .mobile: "Mobile"
        case .sip: "SIP"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.PhoneNumber {
    public enum PhoneType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fax
        case landline
        case mobile
        case sip
        case other(String)
    }
}
