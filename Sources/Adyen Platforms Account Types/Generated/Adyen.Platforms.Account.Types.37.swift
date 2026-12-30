import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShareholderContact: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Platforms.Account.ViasAddress?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("jobTitle")
        public var jobTitle: String?
        public var name: Adyen.Platforms.Account.ViasName?
        @Named("personalData")
        public var personalData: Adyen.Platforms.Account.ViasPersonalData?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber?
        @Named("shareholderCode")
        public var shareholderCode: String?
        @Named("shareholderReference")
        public var shareholderReference: String?
        @Named("shareholderType")
        public var shareholderType: Adyen.Platforms.Account.ShareholderContact.ShareholderType?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Platforms.Account.ViasAddress? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            jobTitle: String? = nil,
            name: Adyen.Platforms.Account.ViasName? = nil,
            personalData: Adyen.Platforms.Account.ViasPersonalData? = nil,
            phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber? = nil,
            shareholderCode: String? = nil,
            shareholderReference: String? = nil,
            shareholderType: Adyen.Platforms.Account.ShareholderContact.ShareholderType? = nil,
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

extension Adyen.Platforms.Account.ShareholderContact.ShareholderType {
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

extension Adyen.Platforms.Account.ShareholderContact {
    public enum ShareholderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case controller
        case owner
        case signatory
        case other(String)
    }
}
