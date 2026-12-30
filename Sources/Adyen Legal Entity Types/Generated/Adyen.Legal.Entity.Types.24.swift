import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trust: Hashable, Sendable, JSON.Coded {
        @Named("countryOfGoverningLaw")
        public var countryOfGoverningLaw: String
        public var name: String
        @Named("registeredAddress")
        public var registeredAddress: Adyen.Legal.Entity.Address
        public var type: Adyen.Legal.Entity.Trust.TypeValue
        @Named("dateOfIncorporation")
        public var dateOfIncorporation: String?
        public var description: String?
        @Named("doingBusinessAs")
        public var doingBusinessAs: String?
        @Named("doingBusinessAsAbsent")
        public var doingBusinessAsAbsent: Bool?
        @Named("principalPlaceOfBusiness")
        public var principalPlaceOfBusiness: Adyen.Legal.Entity.Address?
        @Named("registrationNumber")
        public var registrationNumber: String?
        @Named("residentialAddressIndicator")
        public var residentialAddressIndicator: Bool?
        @Named("taxInformation")
        public var taxInformation: [Adyen.Legal.Entity.TaxInformation]?
        @Named("undefinedBeneficiaryInfo")
        public var undefinedBeneficiaryInfo: [Adyen.Legal.Entity.UndefinedBeneficiary]?
        @Named("vatAbsenceReason")
        public var vatAbsenceReason: Adyen.Legal.Entity.Trust.VatAbsenceReason?
        @Named("vatNumber")
        public var vatNumber: String?

        public init(
            countryOfGoverningLaw: String,
            name: String,
            registeredAddress: Adyen.Legal.Entity.Address,
            type: Adyen.Legal.Entity.Trust.TypeValue,
            dateOfIncorporation: String? = nil,
            description: String? = nil,
            doingBusinessAs: String? = nil,
            doingBusinessAsAbsent: Bool? = nil,
            principalPlaceOfBusiness: Adyen.Legal.Entity.Address? = nil,
            registrationNumber: String? = nil,
            residentialAddressIndicator: Bool? = nil,
            taxInformation: [Adyen.Legal.Entity.TaxInformation]? = nil,
            undefinedBeneficiaryInfo: [Adyen.Legal.Entity.UndefinedBeneficiary]? = nil,
            vatAbsenceReason: Adyen.Legal.Entity.Trust.VatAbsenceReason? = nil,
            vatNumber: String? = nil
        ) {
            self.countryOfGoverningLaw = countryOfGoverningLaw
            self.name = name
            self.registeredAddress = registeredAddress
            self.type = type
            self.dateOfIncorporation = dateOfIncorporation
            self.description = description
            self.doingBusinessAs = doingBusinessAs
            self.doingBusinessAsAbsent = doingBusinessAsAbsent
            self.principalPlaceOfBusiness = principalPlaceOfBusiness
            self.registrationNumber = registrationNumber
            self.residentialAddressIndicator = residentialAddressIndicator
            self.taxInformation = taxInformation
            self.undefinedBeneficiaryInfo = undefinedBeneficiaryInfo
            self.vatAbsenceReason = vatAbsenceReason
            self.vatNumber = vatNumber
        }
    }
}

extension Adyen.Legal.Entity.Trust.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "businessTrust": .businessTrust
            case "cashManagementTrust": .cashManagementTrust
            case "charitableTrust": .charitableTrust
            case "corporateUnitTrust": .corporateUnitTrust
            case "deceasedEstate": .deceasedEstate
            case "discretionaryTrust": .discretionaryTrust
            case "discretionaryInvestmentTrust": .discretionaryInvestmentTrust
            case "discretionaryServicesManagementTrust": .discretionaryServicesManagementTrust
            case "discretionaryTradingTrust": .discretionaryTradingTrust
            case "familyTrust": .familyTrust
            case "firstHomeSaverAccountsTrust": .firstHomeSaverAccountsTrust
            case "fixedTrust": .fixedTrust
            case "fixedUnitTrust": .fixedUnitTrust
            case "hybridTrust": .hybridTrust
            case "listedPublicUnitTrust": .listedPublicUnitTrust
            case "otherTrust": .otherTrust
            case "pooledSuperannuationTrust": .pooledSuperannuationTrust
            case "publicTradingTrust": .publicTradingTrust
            case "unlistedPublicUnitTrust": .unlistedPublicUnitTrust
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .businessTrust: "businessTrust"
        case .cashManagementTrust: "cashManagementTrust"
        case .charitableTrust: "charitableTrust"
        case .corporateUnitTrust: "corporateUnitTrust"
        case .deceasedEstate: "deceasedEstate"
        case .discretionaryTrust: "discretionaryTrust"
        case .discretionaryInvestmentTrust: "discretionaryInvestmentTrust"
        case .discretionaryServicesManagementTrust: "discretionaryServicesManagementTrust"
        case .discretionaryTradingTrust: "discretionaryTradingTrust"
        case .familyTrust: "familyTrust"
        case .firstHomeSaverAccountsTrust: "firstHomeSaverAccountsTrust"
        case .fixedTrust: "fixedTrust"
        case .fixedUnitTrust: "fixedUnitTrust"
        case .hybridTrust: "hybridTrust"
        case .listedPublicUnitTrust: "listedPublicUnitTrust"
        case .otherTrust: "otherTrust"
        case .pooledSuperannuationTrust: "pooledSuperannuationTrust"
        case .publicTradingTrust: "publicTradingTrust"
        case .unlistedPublicUnitTrust: "unlistedPublicUnitTrust"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.Trust.VatAbsenceReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "industryExemption": .industryExemption
            case "belowTaxThreshold": .belowTaxThreshold
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .industryExemption: "industryExemption"
        case .belowTaxThreshold: "belowTaxThreshold"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.Trust {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case businessTrust
        case cashManagementTrust
        case charitableTrust
        case corporateUnitTrust
        case deceasedEstate
        case discretionaryTrust
        case discretionaryInvestmentTrust
        case discretionaryServicesManagementTrust
        case discretionaryTradingTrust
        case familyTrust
        case firstHomeSaverAccountsTrust
        case fixedTrust
        case fixedUnitTrust
        case hybridTrust
        case listedPublicUnitTrust
        case otherTrust
        case pooledSuperannuationTrust
        case publicTradingTrust
        case unlistedPublicUnitTrust
        case other(String)
    }
}

extension Adyen.Legal.Entity.Trust {
    public enum VatAbsenceReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case industryExemption
        case belowTaxThreshold
        case other(String)
    }
}
