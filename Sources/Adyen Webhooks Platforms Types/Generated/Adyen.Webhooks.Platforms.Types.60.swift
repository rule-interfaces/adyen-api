import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalArrangementDetail: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Platforms.ViasAddress
        public var name: String
        public var type: Adyen.Webhooks.Platforms.LegalArrangementDetail.TypeValue
        @Named("legalArrangementCode")
        public var legalArrangementCode: String?
        @Named("legalArrangementEntities")
        public var legalArrangementEntities: [Adyen.Webhooks.Platforms.LegalArrangementEntityDetail]?
        @Named("legalArrangementReference")
        public var legalArrangementReference: String?
        @Named("legalForm")
        public var legalForm: Adyen.Webhooks.Platforms.LegalArrangementDetail.LegalForm?
        @Named("registrationNumber")
        public var registrationNumber: String?
        @Named("taxNumber")
        public var taxNumber: String?

        public init(
            address: Adyen.Webhooks.Platforms.ViasAddress,
            name: String,
            type: Adyen.Webhooks.Platforms.LegalArrangementDetail.TypeValue,
            legalArrangementCode: String? = nil,
            legalArrangementEntities: [Adyen.Webhooks.Platforms.LegalArrangementEntityDetail]? = nil,
            legalArrangementReference: String? = nil,
            legalForm: Adyen.Webhooks.Platforms.LegalArrangementDetail.LegalForm? = nil,
            registrationNumber: String? = nil,
            taxNumber: String? = nil
        ) {
            self.address = address
            self.name = name
            self.type = type
            self.legalArrangementCode = legalArrangementCode
            self.legalArrangementEntities = legalArrangementEntities
            self.legalArrangementReference = legalArrangementReference
            self.legalForm = legalForm
            self.registrationNumber = registrationNumber
            self.taxNumber = taxNumber
        }
    }
}

extension Adyen.Webhooks.Platforms.LegalArrangementDetail.LegalForm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CashManagementTrust": .cashManagementTrust
            case "CorporateUnitTrust": .corporateUnitTrust
            case "DeceasedEstate": .deceasedEstate
            case "DiscretionaryInvestmentTrust": .discretionaryInvestmentTrust
            case "DiscretionaryServicesManagementTrust": .discretionaryServicesManagementTrust
            case "DiscretionaryTradingTrust": .discretionaryTradingTrust
            case "FirstHomeSaverAccountsTrust": .firstHomeSaverAccountsTrust
            case "FixedTrust": .fixedTrust
            case "FixedUnitTrust": .fixedUnitTrust
            case "HybridTrust": .hybridTrust
            case "ListedPublicUnitTrust": .listedPublicUnitTrust
            case "OtherTrust": .otherTrust
            case "PooledSuperannuationTrust": .pooledSuperannuationTrust
            case "PublicTradingTrust": .publicTradingTrust
            case "UnlistedPublicUnitTrust": .unlistedPublicUnitTrust
            case "LimitedPartnership": .limitedPartnership
            case "FamilyPartnership": .familyPartnership
            case "OtherPartnership": .otherPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cashManagementTrust: "CashManagementTrust"
        case .corporateUnitTrust: "CorporateUnitTrust"
        case .deceasedEstate: "DeceasedEstate"
        case .discretionaryInvestmentTrust: "DiscretionaryInvestmentTrust"
        case .discretionaryServicesManagementTrust: "DiscretionaryServicesManagementTrust"
        case .discretionaryTradingTrust: "DiscretionaryTradingTrust"
        case .firstHomeSaverAccountsTrust: "FirstHomeSaverAccountsTrust"
        case .fixedTrust: "FixedTrust"
        case .fixedUnitTrust: "FixedUnitTrust"
        case .hybridTrust: "HybridTrust"
        case .listedPublicUnitTrust: "ListedPublicUnitTrust"
        case .otherTrust: "OtherTrust"
        case .pooledSuperannuationTrust: "PooledSuperannuationTrust"
        case .publicTradingTrust: "PublicTradingTrust"
        case .unlistedPublicUnitTrust: "UnlistedPublicUnitTrust"
        case .limitedPartnership: "LimitedPartnership"
        case .familyPartnership: "FamilyPartnership"
        case .otherPartnership: "OtherPartnership"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.LegalArrangementDetail.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Association": .association
            case "Partnership": .partnership
            case "SoleProprietorship": .soleProprietorship
            case "Trust": .trust
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .association: "Association"
        case .partnership: "Partnership"
        case .soleProprietorship: "SoleProprietorship"
        case .trust: "Trust"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.LegalArrangementDetail {
    public enum LegalForm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cashManagementTrust
        case corporateUnitTrust
        case deceasedEstate
        case discretionaryInvestmentTrust
        case discretionaryServicesManagementTrust
        case discretionaryTradingTrust
        case firstHomeSaverAccountsTrust
        case fixedTrust
        case fixedUnitTrust
        case hybridTrust
        case listedPublicUnitTrust
        case otherTrust
        case pooledSuperannuationTrust
        case publicTradingTrust
        case unlistedPublicUnitTrust
        case limitedPartnership
        case familyPartnership
        case otherPartnership
        case other(String)
    }
}

extension Adyen.Webhooks.Platforms.LegalArrangementDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case association
        case partnership
        case soleProprietorship
        case trust
        case other(String)
    }
}
