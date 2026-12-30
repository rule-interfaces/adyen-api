public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Document: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var type: Adyen.Legal.Entity.Document.TypeValue
        public var attachment: Adyen.Legal.Entity.Attachment?
        public var attachments: [Adyen.Legal.Entity.Attachment]?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiryDate")
        public var expiryDate: String?
        @Named("fileName")
        public var fileName: String?
        public var id: String?
        @Named("issuerCountry")
        public var issuerCountry: String?
        @Named("issuerState")
        public var issuerState: String?
        @Named("modificationDate")
        public var modificationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var number: String?
        public var owner: Adyen.Legal.Entity.OwnerEntity?

        public init(
            description: String,
            type: Adyen.Legal.Entity.Document.TypeValue,
            attachment: Adyen.Legal.Entity.Attachment? = nil,
            attachments: [Adyen.Legal.Entity.Attachment]? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiryDate: String? = nil,
            fileName: String? = nil,
            id: String? = nil,
            issuerCountry: String? = nil,
            issuerState: String? = nil,
            modificationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            number: String? = nil,
            owner: Adyen.Legal.Entity.OwnerEntity? = nil
        ) {
            self.description = description
            self.type = type
            self.attachment = attachment
            self.attachments = attachments
            self.creationDate = creationDate
            self.expiryDate = expiryDate
            self.fileName = fileName
            self.id = id
            self.issuerCountry = issuerCountry
            self.issuerState = issuerState
            self.modificationDate = modificationDate
            self.number = number
            self.owner = owner
        }
    }
}

extension Adyen.Legal.Entity.Document.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bankStatement": .bankStatement
            case "driversLicense": .driversLicense
            case "identityCard": .identityCard
            case "nationalIdNumber": .nationalIdNumber
            case "passport": .passport
            case "proofOfAddress": .proofOfAddress
            case "proofOfNationalIdNumber": .proofOfNationalIdNumber
            case "proofOfResidency": .proofOfResidency
            case "registrationDocument": .registrationDocument
            case "vatDocument": .vatDocument
            case "proofOfOrganizationTaxInfo": .proofOfOrganizationTaxInfo
            case "proofOfIndividualTaxId": .proofOfIndividualTaxId
            case "proofOfOwnership": .proofOfOwnership
            case "proofOfSignatory": .proofOfSignatory
            case "liveSelfie": .liveSelfie
            case "proofOfIndustry": .proofOfIndustry
            case "constitutionalDocument": .constitutionalDocument
            case "proofOfFundingOrWealthSource": .proofOfFundingOrWealthSource
            case "proofOfRelationship": .proofOfRelationship
            case "proofOfDirector": .proofOfDirector
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankStatement: "bankStatement"
        case .driversLicense: "driversLicense"
        case .identityCard: "identityCard"
        case .nationalIdNumber: "nationalIdNumber"
        case .passport: "passport"
        case .proofOfAddress: "proofOfAddress"
        case .proofOfNationalIdNumber: "proofOfNationalIdNumber"
        case .proofOfResidency: "proofOfResidency"
        case .registrationDocument: "registrationDocument"
        case .vatDocument: "vatDocument"
        case .proofOfOrganizationTaxInfo: "proofOfOrganizationTaxInfo"
        case .proofOfIndividualTaxId: "proofOfIndividualTaxId"
        case .proofOfOwnership: "proofOfOwnership"
        case .proofOfSignatory: "proofOfSignatory"
        case .liveSelfie: "liveSelfie"
        case .proofOfIndustry: "proofOfIndustry"
        case .constitutionalDocument: "constitutionalDocument"
        case .proofOfFundingOrWealthSource: "proofOfFundingOrWealthSource"
        case .proofOfRelationship: "proofOfRelationship"
        case .proofOfDirector: "proofOfDirector"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.Document {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankStatement
        case driversLicense
        case identityCard
        case nationalIdNumber
        case passport
        case proofOfAddress
        case proofOfNationalIdNumber
        case proofOfResidency
        case registrationDocument
        case vatDocument
        case proofOfOrganizationTaxInfo
        case proofOfIndividualTaxId
        case proofOfOwnership
        case proofOfSignatory
        case liveSelfie
        case proofOfIndustry
        case constitutionalDocument
        case proofOfFundingOrWealthSource
        case proofOfRelationship
        case proofOfDirector
        case other(String)
    }
}
