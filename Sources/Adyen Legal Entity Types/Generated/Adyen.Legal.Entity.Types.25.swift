import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnincorporatedPartnership: Hashable, Sendable, JSON.Coded {
        @Named("countryOfGoverningLaw")
        public var countryOfGoverningLaw: String
        public var name: String
        @Named("registeredAddress")
        public var registeredAddress: Adyen.Legal.Entity.Address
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
        public var type: Adyen.Legal.Entity.UnincorporatedPartnership.TypeValue?
        @Named("vatAbsenceReason")
        public var vatAbsenceReason: Adyen.Legal.Entity.UnincorporatedPartnership.VatAbsenceReason?
        @Named("vatNumber")
        public var vatNumber: String?

        public init(
            countryOfGoverningLaw: String,
            name: String,
            registeredAddress: Adyen.Legal.Entity.Address,
            dateOfIncorporation: String? = nil,
            description: String? = nil,
            doingBusinessAs: String? = nil,
            doingBusinessAsAbsent: Bool? = nil,
            principalPlaceOfBusiness: Adyen.Legal.Entity.Address? = nil,
            registrationNumber: String? = nil,
            residentialAddressIndicator: Bool? = nil,
            taxInformation: [Adyen.Legal.Entity.TaxInformation]? = nil,
            type: Adyen.Legal.Entity.UnincorporatedPartnership.TypeValue? = nil,
            vatAbsenceReason: Adyen.Legal.Entity.UnincorporatedPartnership.VatAbsenceReason? = nil,
            vatNumber: String? = nil
        ) {
            self.countryOfGoverningLaw = countryOfGoverningLaw
            self.name = name
            self.registeredAddress = registeredAddress
            self.dateOfIncorporation = dateOfIncorporation
            self.description = description
            self.doingBusinessAs = doingBusinessAs
            self.doingBusinessAsAbsent = doingBusinessAsAbsent
            self.principalPlaceOfBusiness = principalPlaceOfBusiness
            self.registrationNumber = registrationNumber
            self.residentialAddressIndicator = residentialAddressIndicator
            self.taxInformation = taxInformation
            self.type = type
            self.vatAbsenceReason = vatAbsenceReason
            self.vatNumber = vatNumber
        }
    }
}

extension Adyen.Legal.Entity.UnincorporatedPartnership.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "limitedPartnership": .limitedPartnership
            case "generalPartnership": .generalPartnership
            case "familyPartnership": .familyPartnership
            case "commercialPartnership": .commercialPartnership
            case "publicPartnership": .publicPartnership
            case "otherPartnership": .otherPartnership
            case "gbr": .gbr
            case "gmbh": .gmbh
            case "kgaa": .kgaa
            case "cv": .cv
            case "vof": .vof
            case "maatschap": .maatschap
            case "privateFundLimitedPartnership": .privateFundLimitedPartnership
            case "businessTrustEntity": .businessTrustEntity
            case "businessPartnership": .businessPartnership
            case "limitedLiabilityPartnership": .limitedLiabilityPartnership
            case "eg": .eg
            case "cooperative": .cooperative
            case "vos": .vos
            case "comunidadDeBienes": .comunidadDeBienes
            case "herenciaYacente": .herenciaYacente
            case "comunidadDePropietarios": .comunidadDePropietarios
            case "sep": .sep
            case "sca": .sca
            case "bt": .bt
            case "kkt": .kkt
            case "scs": .scs
            case "snc": .snc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .limitedPartnership: "limitedPartnership"
        case .generalPartnership: "generalPartnership"
        case .familyPartnership: "familyPartnership"
        case .commercialPartnership: "commercialPartnership"
        case .publicPartnership: "publicPartnership"
        case .otherPartnership: "otherPartnership"
        case .gbr: "gbr"
        case .gmbh: "gmbh"
        case .kgaa: "kgaa"
        case .cv: "cv"
        case .vof: "vof"
        case .maatschap: "maatschap"
        case .privateFundLimitedPartnership: "privateFundLimitedPartnership"
        case .businessTrustEntity: "businessTrustEntity"
        case .businessPartnership: "businessPartnership"
        case .limitedLiabilityPartnership: "limitedLiabilityPartnership"
        case .eg: "eg"
        case .cooperative: "cooperative"
        case .vos: "vos"
        case .comunidadDeBienes: "comunidadDeBienes"
        case .herenciaYacente: "herenciaYacente"
        case .comunidadDePropietarios: "comunidadDePropietarios"
        case .sep: "sep"
        case .sca: "sca"
        case .bt: "bt"
        case .kkt: "kkt"
        case .scs: "scs"
        case .snc: "snc"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.UnincorporatedPartnership.VatAbsenceReason {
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

extension Adyen.Legal.Entity.UnincorporatedPartnership {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case limitedPartnership
        case generalPartnership
        case familyPartnership
        case commercialPartnership
        case publicPartnership
        case otherPartnership
        case gbr
        case gmbh
        case kgaa
        case cv
        case vof
        case maatschap
        case privateFundLimitedPartnership
        case businessTrustEntity
        case businessPartnership
        case limitedLiabilityPartnership
        case eg
        case cooperative
        case vos
        case comunidadDeBienes
        case herenciaYacente
        case comunidadDePropietarios
        case sep
        case sca
        case bt
        case kkt
        case scs
        case snc
        case other(String)
    }
}

extension Adyen.Legal.Entity.UnincorporatedPartnership {
    public enum VatAbsenceReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case industryExemption
        case belowTaxThreshold
        case other(String)
    }
}
