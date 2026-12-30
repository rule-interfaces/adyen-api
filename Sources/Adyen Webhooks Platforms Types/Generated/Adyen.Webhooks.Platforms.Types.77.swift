import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareholderContact: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Platforms.ViasAddress?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("jobTitle")
        public var jobTitle: String?
        public var name: Adyen.Webhooks.Platforms.ViasName?
        @Named("personalData")
        public var personalData: Adyen.Webhooks.Platforms.ViasPersonalData?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber?
        @Named("shareholderCode")
        public var shareholderCode: String?
        @Named("shareholderReference")
        public var shareholderReference: String?
        @Named("shareholderType")
        public var shareholderType: Adyen.Webhooks.Platforms.ShareholderContact.ShareholderType?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Webhooks.Platforms.ViasAddress? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            jobTitle: String? = nil,
            name: Adyen.Webhooks.Platforms.ViasName? = nil,
            personalData: Adyen.Webhooks.Platforms.ViasPersonalData? = nil,
            phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber? = nil,
            shareholderCode: String? = nil,
            shareholderReference: String? = nil,
            shareholderType: Adyen.Webhooks.Platforms.ShareholderContact.ShareholderType? = nil,
            webAddress: String? = nil
        ) {
            self.address = address
            self.email = email
            self.fullPhoneNumber = fullPhoneNumber
            self.jobTitle = jobTitle
            self.name = name
            self.personalData = personalData
            self.phoneNumber = phoneNumber
            self.shareholderCode = shareholderCode
            self.shareholderReference = shareholderReference
            self.shareholderType = shareholderType
            self.webAddress = webAddress
        }
    }
}

extension Adyen.Webhooks.Platforms.ShareholderContact.ShareholderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Controller": .controller
            case "Owner": .owner
            case "Signatory": .signatory
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .controller: "Controller"
        case .owner: "Owner"
        case .signatory: "Signatory"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.ShareholderContact {
    public enum ShareholderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case controller
        case owner
        case signatory
        case other(String)
    }
}
