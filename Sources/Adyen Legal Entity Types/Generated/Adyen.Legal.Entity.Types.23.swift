import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoleProprietorship: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("registeredAddress")
        public var registeredAddress: Adyen.Legal.Entity.Address
        @Named("countryOfGoverningLaw")
        public var countryOfGoverningLaw: String?
        @Named("dateOfIncorporation")
        public var dateOfIncorporation: String?
        @Named("doingBusinessAs")
        public var doingBusinessAs: String?
        @Named("doingBusinessAsAbsent")
        public var doingBusinessAsAbsent: Bool?
        @Named("financialReports")
        public var financialReports: [Adyen.Legal.Entity.FinancialReport]?
        @Named("principalPlaceOfBusiness")
        public var principalPlaceOfBusiness: Adyen.Legal.Entity.Address?
        @Named("registrationNumber")
        public var registrationNumber: String?
        @Named("residentialAddressIndicator")
        public var residentialAddressIndicator: Bool?
        @Named("taxAbsent")
        public var taxAbsent: Bool?
        @Named("taxInformation")
        public var taxInformation: [Adyen.Legal.Entity.TaxInformation]?
        @Named("vatAbsenceReason")
        public var vatAbsenceReason: Adyen.Legal.Entity.SoleProprietorship.VatAbsenceReason?
        @Named("vatNumber")
        public var vatNumber: String?

        public init(
            name: String,
            registeredAddress: Adyen.Legal.Entity.Address,
            countryOfGoverningLaw: String? = nil,
            dateOfIncorporation: String? = nil,
            doingBusinessAs: String? = nil,
            doingBusinessAsAbsent: Bool? = nil,
            financialReports: [Adyen.Legal.Entity.FinancialReport]? = nil,
            principalPlaceOfBusiness: Adyen.Legal.Entity.Address? = nil,
            registrationNumber: String? = nil,
            residentialAddressIndicator: Bool? = nil,
            taxAbsent: Bool? = nil,
            taxInformation: [Adyen.Legal.Entity.TaxInformation]? = nil,
            vatAbsenceReason: Adyen.Legal.Entity.SoleProprietorship.VatAbsenceReason? = nil,
            vatNumber: String? = nil
        ) {
            self.name = name
            self.registeredAddress = registeredAddress
            self.countryOfGoverningLaw = countryOfGoverningLaw
            self.dateOfIncorporation = dateOfIncorporation
            self.doingBusinessAs = doingBusinessAs
            self.doingBusinessAsAbsent = doingBusinessAsAbsent
            self.financialReports = financialReports
            self.principalPlaceOfBusiness = principalPlaceOfBusiness
            self.registrationNumber = registrationNumber
            self.residentialAddressIndicator = residentialAddressIndicator
            self.taxAbsent = taxAbsent
            self.taxInformation = taxInformation
            self.vatAbsenceReason = vatAbsenceReason
            self.vatNumber = vatNumber
        }
    }
}

extension Adyen.Legal.Entity.SoleProprietorship.VatAbsenceReason {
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

extension Adyen.Legal.Entity.SoleProprietorship {
    public enum VatAbsenceReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case industryExemption
        case belowTaxThreshold
        case other(String)
    }
}
