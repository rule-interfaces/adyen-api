import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        @Named("legalName")
        public var legalName: String
        @Named("registeredAddress")
        public var registeredAddress: Adyen.Legal.Entity.Address
        @Named("countryOfGoverningLaw")
        public var countryOfGoverningLaw: String?
        @Named("dateOfIncorporation")
        public var dateOfIncorporation: String?
        @Named("dateOfInitiationOfLegalProceeding")
        public var dateOfInitiationOfLegalProceeding: String?
        public var description: String?
        @Named("doingBusinessAs")
        public var doingBusinessAs: String?
        @Named("doingBusinessAsAbsent")
        public var doingBusinessAsAbsent: Bool?
        @Named("economicSector")
        public var economicSector: String?
        public var email: String?
        @Named("financialReports")
        public var financialReports: [Adyen.Legal.Entity.FinancialReport]?
        @Named("globalLegalEntityIdentifier")
        public var globalLegalEntityIdentifier: String?
        @Named("headOfficeIndicator")
        public var headOfficeIndicator: Bool?
        @Named("institutionalSector")
        public var institutionalSector: Adyen.Legal.Entity.Organization.InstitutionalSector?
        @Named("legalForm")
        public var legalForm: String?
        public var phone: Adyen.Legal.Entity.PhoneNumber?
        @Named("principalPlaceOfBusiness")
        public var principalPlaceOfBusiness: Adyen.Legal.Entity.Address?
        @Named("registrationNumber")
        public var registrationNumber: String?
        @Named("registrationNumberAbsent")
        public var registrationNumberAbsent: Bool?
        @Named("residentialAddressIndicator")
        public var residentialAddressIndicator: Bool?
        @Named("statusOfLegalProceeding")
        public var statusOfLegalProceeding: Adyen.Legal.Entity.Organization.StatusOfLegalProceeding?
        @Named("stockData")
        public var stockData: Adyen.Legal.Entity.StockData?
        public var support: Adyen.Legal.Entity.Support?
        @Named("taxInformation")
        public var taxInformation: [Adyen.Legal.Entity.TaxInformation]?
        @Named("taxReportingClassification")
        public var taxReportingClassification: Adyen.Legal.Entity.TaxReportingClassification?
        public var type: Adyen.Legal.Entity.Organization.TypeValue?
        @Named("vatAbsenceReason")
        public var vatAbsenceReason: Adyen.Legal.Entity.Organization.VatAbsenceReason?
        @Named("vatNumber")
        public var vatNumber: String?
        @Named("webData")
        public var webData: Adyen.Legal.Entity.WebData?

        @inline(never)
        public init(
            legalName: String,
            registeredAddress: Adyen.Legal.Entity.Address,
            countryOfGoverningLaw: String? = nil,
            dateOfIncorporation: String? = nil,
            dateOfInitiationOfLegalProceeding: String? = nil,
            description: String? = nil,
            doingBusinessAs: String? = nil,
            doingBusinessAsAbsent: Bool? = nil,
            economicSector: String? = nil,
            email: String? = nil,
            financialReports: [Adyen.Legal.Entity.FinancialReport]? = nil,
            globalLegalEntityIdentifier: String? = nil,
            headOfficeIndicator: Bool? = nil,
            institutionalSector: Adyen.Legal.Entity.Organization.InstitutionalSector? = nil,
            legalForm: String? = nil,
            phone: Adyen.Legal.Entity.PhoneNumber? = nil,
            principalPlaceOfBusiness: Adyen.Legal.Entity.Address? = nil,
            registrationNumber: String? = nil,
            registrationNumberAbsent: Bool? = nil,
            residentialAddressIndicator: Bool? = nil,
            statusOfLegalProceeding: Adyen.Legal.Entity.Organization.StatusOfLegalProceeding? = nil,
            stockData: Adyen.Legal.Entity.StockData? = nil,
            support: Adyen.Legal.Entity.Support? = nil,
            taxInformation: [Adyen.Legal.Entity.TaxInformation]? = nil,
            taxReportingClassification: Adyen.Legal.Entity.TaxReportingClassification? = nil,
            type: Adyen.Legal.Entity.Organization.TypeValue? = nil,
            vatAbsenceReason: Adyen.Legal.Entity.Organization.VatAbsenceReason? = nil,
            vatNumber: String? = nil,
            webData: Adyen.Legal.Entity.WebData? = nil
        ) {
            self.legalName = legalName
            self.registeredAddress = registeredAddress
            self.countryOfGoverningLaw = countryOfGoverningLaw
            self.dateOfIncorporation = dateOfIncorporation
            self.dateOfInitiationOfLegalProceeding = dateOfInitiationOfLegalProceeding
            self.description = description
            self.doingBusinessAs = doingBusinessAs
            self.doingBusinessAsAbsent = doingBusinessAsAbsent
            self.economicSector = economicSector
            self.email = email
            self.financialReports = financialReports
            self.globalLegalEntityIdentifier = globalLegalEntityIdentifier
            self.headOfficeIndicator = headOfficeIndicator
            self.institutionalSector = institutionalSector
            self.legalForm = legalForm
            self.phone = phone
            self.principalPlaceOfBusiness = principalPlaceOfBusiness
            self.registrationNumber = registrationNumber
            self.registrationNumberAbsent = registrationNumberAbsent
            self.residentialAddressIndicator = residentialAddressIndicator
            self.statusOfLegalProceeding = statusOfLegalProceeding
            self.stockData = stockData
            self.support = support
            self.taxInformation = taxInformation
            self.taxReportingClassification = taxReportingClassification
            self.type = type
            self.vatAbsenceReason = vatAbsenceReason
            self.vatNumber = vatNumber
            self.webData = webData
        }
    }
}

extension Adyen.Legal.Entity.Organization.InstitutionalSector {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nonFinancialCorporation": .nonFinancialCorporation
            case "centralBank": .centralBank
            case "creditInstitutions": .creditInstitutions
            case "depositTakingCorporations": .depositTakingCorporations
            case "moneyMarketFunds": .moneyMarketFunds
            case "nonMMFInvestmentFunds": .nonMmfInvestmentFunds
            case "financialVehicleCorporation": .financialVehicleCorporation
            case "otherFinancialIntermediaries": .otherFinancialIntermediaries
            case "financialAuxiliaries": .financialAuxiliaries
            case "captiveFinancialInstitutionsAndMoneyLenders": .captiveFinancialInstitutionsAndMoneyLenders
            case "insuranceCorporations": .insuranceCorporations
            case "pensionFunds": .pensionFunds
            case "centralGovernment": .centralGovernment
            case "stateGovernment": .stateGovernment
            case "localGovernment": .localGovernment
            case "socialSecurityFunds": .socialSecurityFunds
            case "nonProfitInstitutionsServingHouseholds": .nonProfitInstitutionsServingHouseholds
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nonFinancialCorporation: "nonFinancialCorporation"
        case .centralBank: "centralBank"
        case .creditInstitutions: "creditInstitutions"
        case .depositTakingCorporations: "depositTakingCorporations"
        case .moneyMarketFunds: "moneyMarketFunds"
        case .nonMmfInvestmentFunds: "nonMMFInvestmentFunds"
        case .financialVehicleCorporation: "financialVehicleCorporation"
        case .otherFinancialIntermediaries: "otherFinancialIntermediaries"
        case .financialAuxiliaries: "financialAuxiliaries"
        case .captiveFinancialInstitutionsAndMoneyLenders: "captiveFinancialInstitutionsAndMoneyLenders"
        case .insuranceCorporations: "insuranceCorporations"
        case .pensionFunds: "pensionFunds"
        case .centralGovernment: "centralGovernment"
        case .stateGovernment: "stateGovernment"
        case .localGovernment: "localGovernment"
        case .socialSecurityFunds: "socialSecurityFunds"
        case .nonProfitInstitutionsServingHouseholds: "nonProfitInstitutionsServingHouseholds"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.Organization.StatusOfLegalProceeding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "noLegalActionsTaken": .noLegalActionsTaken
            case "underJudicialAdministration": .underJudicialAdministration
            case "bankruptcyInsolvency": .bankruptcyInsolvency
            case "otherLegalMeasures": .otherLegalMeasures
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noLegalActionsTaken: "noLegalActionsTaken"
        case .underJudicialAdministration: "underJudicialAdministration"
        case .bankruptcyInsolvency: "bankruptcyInsolvency"
        case .otherLegalMeasures: "otherLegalMeasures"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.Organization.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "associationIncorporated": .associationIncorporated
            case "governmentalOrganization": .governmentalOrganization
            case "listedPublicCompany": .listedPublicCompany
            case "nonProfit": .nonProfit
            case "partnershipIncorporated": .partnershipIncorporated
            case "privateCompany": .privateCompany
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .associationIncorporated: "associationIncorporated"
        case .governmentalOrganization: "governmentalOrganization"
        case .listedPublicCompany: "listedPublicCompany"
        case .nonProfit: "nonProfit"
        case .partnershipIncorporated: "partnershipIncorporated"
        case .privateCompany: "privateCompany"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.Organization.VatAbsenceReason {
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

extension Adyen.Legal.Entity.Organization {
    public enum InstitutionalSector: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nonFinancialCorporation
        case centralBank
        case creditInstitutions
        case depositTakingCorporations
        case moneyMarketFunds
        case nonMmfInvestmentFunds
        case financialVehicleCorporation
        case otherFinancialIntermediaries
        case financialAuxiliaries
        case captiveFinancialInstitutionsAndMoneyLenders
        case insuranceCorporations
        case pensionFunds
        case centralGovernment
        case stateGovernment
        case localGovernment
        case socialSecurityFunds
        case nonProfitInstitutionsServingHouseholds
        case other(String)
    }
}

extension Adyen.Legal.Entity.Organization {
    public enum StatusOfLegalProceeding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noLegalActionsTaken
        case underJudicialAdministration
        case bankruptcyInsolvency
        case otherLegalMeasures
        case other(String)
    }
}

extension Adyen.Legal.Entity.Organization {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case associationIncorporated
        case governmentalOrganization
        case listedPublicCompany
        case nonProfit
        case partnershipIncorporated
        case privateCompany
        case other(String)
    }
}

extension Adyen.Legal.Entity.Organization {
    public enum VatAbsenceReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case industryExemption
        case belowTaxThreshold
        case other(String)
    }
}
