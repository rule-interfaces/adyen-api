import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntity: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var capabilities: [String: Adyen.Legal.Entity.LegalEntityCapability]?
        @Named("documentDetails")
        public var documentDetails: [Adyen.Legal.Entity.DocumentReference]?
        public var documents: [Adyen.Legal.Entity.EntityReference]?
        @Named("entityAssociations")
        public var entityAssociations: [Adyen.Legal.Entity.LegalEntityAssociation]?
        public var individual: Adyen.Legal.Entity.Individual?
        public var organization: Adyen.Legal.Entity.Organization?
        public var problems: [Adyen.Legal.Entity.CapabilityProblem]?
        public var reference: String?
        @Named("soleProprietorship")
        public var soleProprietorship: Adyen.Legal.Entity.SoleProprietorship?
        @Named("transferInstruments")
        public var transferInstruments: [Adyen.Legal.Entity.TransferInstrumentReference]?
        public var trust: Adyen.Legal.Entity.Trust?
        public var type: Adyen.Legal.Entity.LegalEntity.TypeValue?
        @Named("unincorporatedPartnership")
        public var unincorporatedPartnership: Adyen.Legal.Entity.UnincorporatedPartnership?
        @Named("verificationDeadlines")
        public var verificationDeadlines: [Adyen.Legal.Entity.VerificationDeadline]?
        @Named("verificationPlan")
        public var verificationPlan: String?

        @inline(never)
        public init(
            id: String,
            capabilities: [String: Adyen.Legal.Entity.LegalEntityCapability]? = nil,
            documentDetails: [Adyen.Legal.Entity.DocumentReference]? = nil,
            documents: [Adyen.Legal.Entity.EntityReference]? = nil,
            entityAssociations: [Adyen.Legal.Entity.LegalEntityAssociation]? = nil,
            individual: Adyen.Legal.Entity.Individual? = nil,
            organization: Adyen.Legal.Entity.Organization? = nil,
            problems: [Adyen.Legal.Entity.CapabilityProblem]? = nil,
            reference: String? = nil,
            soleProprietorship: Adyen.Legal.Entity.SoleProprietorship? = nil,
            transferInstruments: [Adyen.Legal.Entity.TransferInstrumentReference]? = nil,
            trust: Adyen.Legal.Entity.Trust? = nil,
            type: Adyen.Legal.Entity.LegalEntity.TypeValue? = nil,
            unincorporatedPartnership: Adyen.Legal.Entity.UnincorporatedPartnership? = nil,
            verificationDeadlines: [Adyen.Legal.Entity.VerificationDeadline]? = nil,
            verificationPlan: String? = nil
        ) {
            self.id = id
            self.capabilities = capabilities
            self.documentDetails = documentDetails
            self.documents = documents
            self.entityAssociations = entityAssociations
            self.individual = individual
            self.organization = organization
            self.problems = problems
            self.reference = reference
            self.soleProprietorship = soleProprietorship
            self.transferInstruments = transferInstruments
            self.trust = trust
            self.type = type
            self.unincorporatedPartnership = unincorporatedPartnership
            self.verificationDeadlines = verificationDeadlines
            self.verificationPlan = verificationPlan
        }
    }
}

extension Adyen.Legal.Entity.LegalEntity.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "organization": .organization
            case "soleProprietorship": .soleProprietorship
            case "trust": .trust
            case "unincorporatedPartnership": .unincorporatedPartnership
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .organization: "organization"
        case .soleProprietorship: "soleProprietorship"
        case .trust: "trust"
        case .unincorporatedPartnership: "unincorporatedPartnership"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.LegalEntity {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case organization
        case soleProprietorship
        case trust
        case unincorporatedPartnership
        case other(String)
    }
}
