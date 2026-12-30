import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityAssociation: Hashable, Sendable, JSON.Coded {
        @Named("legalEntityId")
        public var legalEntityId: String
        public var type: Adyen.Legal.Entity.LegalEntityAssociation.TypeValue
        @Named("associatorId")
        public var associatorId: String?
        @Named("entityType")
        public var entityType: String?
        @Named("jobTitle")
        public var jobTitle: String?
        public var name: String?
        public var nominee: Bool?
        public var relationship: String?
        @Named("settlorExemptionReason")
        public var settlorExemptionReason: [String]?

        public init(
            legalEntityId: String,
            type: Adyen.Legal.Entity.LegalEntityAssociation.TypeValue,
            associatorId: String? = nil,
            entityType: String? = nil,
            jobTitle: String? = nil,
            name: String? = nil,
            nominee: Bool? = nil,
            relationship: String? = nil,
            settlorExemptionReason: [String]? = nil
        ) {
            self.legalEntityId = legalEntityId
            self.type = type
            self.associatorId = associatorId
            self.entityType = entityType
            self.jobTitle = jobTitle
            self.name = name
            self.nominee = nominee
            self.relationship = relationship
            self.settlorExemptionReason = settlorExemptionReason
        }
    }
}

extension Adyen.Legal.Entity.LegalEntityAssociation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "definedBeneficiary": .definedBeneficiary
            case "director": .director
            case "immediateParentCompany": .immediateParentCompany
            case "legalRepresentative": .legalRepresentative
            case "pciSignatory": .pciSignatory
            case "protector": .protector
            case "secondaryPartner": .secondaryPartner
            case "secondaryTrustee": .secondaryTrustee
            case "settlor": .settlor
            case "signatory": .signatory
            case "soleProprietorship": .soleProprietorship
            case "trust": .trust
            case "trustOwnership": .trustOwnership
            case "uboThroughControl": .uboThroughControl
            case "uboThroughOwnership": .uboThroughOwnership
            case "ultimateParentCompany": .ultimateParentCompany
            case "undefinedBeneficiary": .undefinedBeneficiary
            case "unincorporatedPartnership": .unincorporatedPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .definedBeneficiary: "definedBeneficiary"
        case .director: "director"
        case .immediateParentCompany: "immediateParentCompany"
        case .legalRepresentative: "legalRepresentative"
        case .pciSignatory: "pciSignatory"
        case .protector: "protector"
        case .secondaryPartner: "secondaryPartner"
        case .secondaryTrustee: "secondaryTrustee"
        case .settlor: "settlor"
        case .signatory: "signatory"
        case .soleProprietorship: "soleProprietorship"
        case .trust: "trust"
        case .trustOwnership: "trustOwnership"
        case .uboThroughControl: "uboThroughControl"
        case .uboThroughOwnership: "uboThroughOwnership"
        case .ultimateParentCompany: "ultimateParentCompany"
        case .undefinedBeneficiary: "undefinedBeneficiary"
        case .unincorporatedPartnership: "unincorporatedPartnership"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.LegalEntityAssociation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case definedBeneficiary
        case director
        case immediateParentCompany
        case legalRepresentative
        case pciSignatory
        case protector
        case secondaryPartner
        case secondaryTrustee
        case settlor
        case signatory
        case soleProprietorship
        case trust
        case trustOwnership
        case uboThroughControl
        case uboThroughOwnership
        case ultimateParentCompany
        case undefinedBeneficiary
        case unincorporatedPartnership
        case other(String)
    }
}
