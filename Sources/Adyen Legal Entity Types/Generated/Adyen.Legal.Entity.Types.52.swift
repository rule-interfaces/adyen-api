import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxReportingClassification: Hashable, Sendable, JSON.Coded {
        @Named("businessType")
        public var businessType: Adyen.Legal.Entity.TaxReportingClassification.BusinessType?
        @Named("financialInstitutionNumber")
        public var financialInstitutionNumber: String?
        @Named("mainSourceOfIncome")
        public var mainSourceOfIncome: Adyen.Legal.Entity.TaxReportingClassification.MainSourceOfIncome?
        public var type: Adyen.Legal.Entity.TaxReportingClassification.TypeValue?

        public init(
            businessType: Adyen.Legal.Entity.TaxReportingClassification.BusinessType? = nil,
            financialInstitutionNumber: String? = nil,
            mainSourceOfIncome: Adyen.Legal.Entity.TaxReportingClassification.MainSourceOfIncome? = nil,
            type: Adyen.Legal.Entity.TaxReportingClassification.TypeValue? = nil
        ) {
            self.businessType = businessType
            self.financialInstitutionNumber = financialInstitutionNumber
            self.mainSourceOfIncome = mainSourceOfIncome
            self.type = type
        }
    }
}

extension Adyen.Legal.Entity.TaxReportingClassification.BusinessType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "other": .other
            case "listedPublicCompany": .listedPublicCompany
            case "subsidiaryOfListedPublicCompany": .subsidiaryOfListedPublicCompany
            case "governmentalOrganization": .governmentalOrganization
            case "internationalOrganization": .internationalOrganization
            case "financialInstitution": .financialInstitution
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .other: "other"
        case .listedPublicCompany: "listedPublicCompany"
        case .subsidiaryOfListedPublicCompany: "subsidiaryOfListedPublicCompany"
        case .governmentalOrganization: "governmentalOrganization"
        case .internationalOrganization: "internationalOrganization"
        case .financialInstitution: "financialInstitution"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Legal.Entity.TaxReportingClassification.MainSourceOfIncome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "businessOperation": .businessOperation
            case "realEstateSales": .realEstateSales
            case "investmentInterestOrRoyalty": .investmentInterestOrRoyalty
            case "propertyRental": .propertyRental
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .businessOperation: "businessOperation"
        case .realEstateSales: "realEstateSales"
        case .investmentInterestOrRoyalty: "investmentInterestOrRoyalty"
        case .propertyRental: "propertyRental"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Legal.Entity.TaxReportingClassification.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nonFinancialNonReportable": .nonFinancialNonReportable
            case "financialNonReportable": .financialNonReportable
            case "nonFinancialActive": .nonFinancialActive
            case "nonFinancialPassive": .nonFinancialPassive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonFinancialNonReportable: "nonFinancialNonReportable"
        case .financialNonReportable: "financialNonReportable"
        case .nonFinancialActive: "nonFinancialActive"
        case .nonFinancialPassive: "nonFinancialPassive"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.TaxReportingClassification {
    public enum BusinessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case other
        case listedPublicCompany
        case subsidiaryOfListedPublicCompany
        case governmentalOrganization
        case internationalOrganization
        case financialInstitution
        case otherValue(String)
    }
}

extension Adyen.Legal.Entity.TaxReportingClassification {
    public enum MainSourceOfIncome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case businessOperation
        case realEstateSales
        case investmentInterestOrRoyalty
        case propertyRental
        case other
        case otherValue(String)
    }
}

extension Adyen.Legal.Entity.TaxReportingClassification {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonFinancialNonReportable
        case financialNonReportable
        case nonFinancialActive
        case nonFinancialPassive
        case other(String)
    }
}
