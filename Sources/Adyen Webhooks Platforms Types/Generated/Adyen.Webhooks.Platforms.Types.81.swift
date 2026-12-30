import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalArrangementEntityDetail: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Platforms.ViasAddress?
        @Named("businessDetails")
        public var businessDetails: Adyen.Webhooks.Platforms.BusinessDetails?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("individualDetails")
        public var individualDetails: Adyen.Webhooks.Platforms.IndividualDetails?
        @Named("legalArrangementEntityCode")
        public var legalArrangementEntityCode: String?
        @Named("legalArrangementEntityReference")
        public var legalArrangementEntityReference: String?
        @Named("legalArrangementMembers")
        public var legalArrangementMembers: [Adyen.Webhooks.Platforms.LegalArrangementEntityDetail.LegalArrangementMembers]?
        @Named("legalEntityType")
        public var legalEntityType: Adyen.Webhooks.Platforms.LegalArrangementEntityDetail.LegalEntityType?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Webhooks.Platforms.ViasAddress? = nil,
            businessDetails: Adyen.Webhooks.Platforms.BusinessDetails? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            individualDetails: Adyen.Webhooks.Platforms.IndividualDetails? = nil,
            legalArrangementEntityCode: String? = nil,
            legalArrangementEntityReference: String? = nil,
            legalArrangementMembers: [Adyen.Webhooks.Platforms.LegalArrangementEntityDetail.LegalArrangementMembers]? = nil,
            legalEntityType: Adyen.Webhooks.Platforms.LegalArrangementEntityDetail.LegalEntityType? = nil,
            phoneNumber: Adyen.Webhooks.Platforms.ViasPhoneNumber? = nil,
            webAddress: String? = nil
        ) {
            self.address = address
            self.businessDetails = businessDetails
            self.email = email
            self.fullPhoneNumber = fullPhoneNumber
            self.individualDetails = individualDetails
            self.legalArrangementEntityCode = legalArrangementEntityCode
            self.legalArrangementEntityReference = legalArrangementEntityReference
            self.legalArrangementMembers = legalArrangementMembers
            self.legalEntityType = legalEntityType
            self.phoneNumber = phoneNumber
            self.webAddress = webAddress
        }
    }
}

extension Adyen.Webhooks.Platforms.LegalArrangementEntityDetail.LegalArrangementMembers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Beneficiary": .beneficiary
            case "ControllingPerson": .controllingPerson
            case "Partner": .partner
            case "Protector": .protector
            case "Settlor": .settlor
            case "Shareholder": .shareholder
            case "Trustee": .trustee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .beneficiary: "Beneficiary"
        case .controllingPerson: "ControllingPerson"
        case .partner: "Partner"
        case .protector: "Protector"
        case .settlor: "Settlor"
        case .shareholder: "Shareholder"
        case .trustee: "Trustee"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.LegalArrangementEntityDetail.LegalEntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Business": .business
            case "Individual": .individual
            case "NonProfit": .nonProfit
            case "Partnership": .partnership
            case "PublicCompany": .publicCompany
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "Business"
        case .individual: "Individual"
        case .nonProfit: "NonProfit"
        case .partnership: "Partnership"
        case .publicCompany: "PublicCompany"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.LegalArrangementEntityDetail {
    public enum LegalArrangementMembers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beneficiary
        case controllingPerson
        case partner
        case protector
        case settlor
        case shareholder
        case trustee
        case other(String)
    }
}

extension Adyen.Webhooks.Platforms.LegalArrangementEntityDetail {
    public enum LegalEntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case individual
        case nonProfit
        case partnership
        case publicCompany
        case other(String)
    }
}
