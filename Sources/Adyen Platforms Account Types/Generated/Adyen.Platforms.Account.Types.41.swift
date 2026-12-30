import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalArrangementEntityDetail: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Platforms.Account.ViasAddress?
        @Named("businessDetails")
        public var businessDetails: Adyen.Platforms.Account.BusinessDetails?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("individualDetails")
        public var individualDetails: Adyen.Platforms.Account.IndividualDetails?
        @Named("legalArrangementEntityCode")
        public var legalArrangementEntityCode: String?
        @Named("legalArrangementEntityReference")
        public var legalArrangementEntityReference: String?
        @Named("legalArrangementMembers")
        public var legalArrangementMembers: [Adyen.Platforms.Account.LegalArrangementEntityDetail.LegalArrangementMembers]?
        @Named("legalEntityType")
        public var legalEntityType: Adyen.Platforms.Account.LegalArrangementEntityDetail.LegalEntityType?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Platforms.Account.ViasAddress? = nil,
            businessDetails: Adyen.Platforms.Account.BusinessDetails? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            individualDetails: Adyen.Platforms.Account.IndividualDetails? = nil,
            legalArrangementEntityCode: String? = nil,
            legalArrangementEntityReference: String? = nil,
            legalArrangementMembers: [Adyen.Platforms.Account.LegalArrangementEntityDetail.LegalArrangementMembers]? = nil,
            legalEntityType: Adyen.Platforms.Account.LegalArrangementEntityDetail.LegalEntityType? = nil,
            phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber? = nil,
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

extension Adyen.Platforms.Account.LegalArrangementEntityDetail.LegalArrangementMembers {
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

extension Adyen.Platforms.Account.LegalArrangementEntityDetail.LegalEntityType {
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

extension Adyen.Platforms.Account.LegalArrangementEntityDetail {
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

extension Adyen.Platforms.Account.LegalArrangementEntityDetail {
    public enum LegalEntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case individual
        case nonProfit
        case partnership
        case publicCompany
        case other(String)
    }
}
