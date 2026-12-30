public import Adyen_Legal_Entity_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AdyenLegalEntityContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AdyenLegalEntityContracts.API.Documents.Request.CreateHeaders,
                _ request: AdyenLegalEntityContracts.API.Documents.Request.Create
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.Document
            func get(id: String, _ query: AdyenLegalEntityContracts.API.Documents.Request.GetQuery) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.Document
            func update(
                id: String,
                _ headers: AdyenLegalEntityContracts.API.Documents.Request.UpdateHeaders,
                _ request: AdyenLegalEntityContracts.API.Documents.Request.Update
            ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.Document
            func delete(id: String) async throws(Adyen.Legal.Entity.Failure)
        }
    }
}

extension AdyenLegalEntityContracts.API.Documents: HTTP.Interface {}

extension AdyenLegalEntityContracts.API.Documents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "lem/v4/documents"
        HTTP.Header.record(AdyenLegalEntityContracts.API.Documents.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenLegalEntityContracts.API.Documents.Request.Create.self)
    }
}

extension AdyenLegalEntityContracts.API.Documents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "lem/v4/documents"
        \.id
        HTTP.Query.form(AdyenLegalEntityContracts.API.Documents.Request.GetQuery.self)
    }
}

extension AdyenLegalEntityContracts.API.Documents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "lem/v4/documents"
        \.id
        HTTP.Header.record(AdyenLegalEntityContracts.API.Documents.Request.UpdateHeaders.self)
        HTTP.Body.json(AdyenLegalEntityContracts.API.Documents.Request.Update.self)
    }
}

extension AdyenLegalEntityContracts.API.Documents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "lem/v4/documents"
        \.id
    }
}

extension AdyenLegalEntityContracts.API.Documents {
    public enum Request {}
}

extension AdyenLegalEntityContracts.API.Documents.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var type: AdyenLegalEntityContracts.API.Documents.Request.Create.TypeValue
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
            type: AdyenLegalEntityContracts.API.Documents.Request.Create.TypeValue,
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

extension AdyenLegalEntityContracts.API.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("skipContent")
        public var skipContent: Bool?

        public init(skipContent: Bool? = nil) {
            self.skipContent = skipContent
        }
    }
}

extension AdyenLegalEntityContracts.API.Documents.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var type: AdyenLegalEntityContracts.API.Documents.Request.Update.TypeValue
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
            type: AdyenLegalEntityContracts.API.Documents.Request.Update.TypeValue,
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

extension AdyenLegalEntityContracts.API.Documents.Request.CreateHeaders {
    public static var names: [String] { ["x-requested-verification-code"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRequestedVerificationCode: values.xRequestedVerificationCode)
    }

    public var values: Values { .init(xRequestedVerificationCode: xRequestedVerificationCode) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenLegalEntityContracts.API.Documents.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-requested-verification-code")
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.Documents.Request.Create.TypeValue {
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

extension AdyenLegalEntityContracts.API.Documents.Request.Create {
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

extension AdyenLegalEntityContracts.API.Documents.Request.UpdateHeaders {
    public static var names: [String] { ["x-requested-verification-code"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRequestedVerificationCode: values.xRequestedVerificationCode)
    }

    public var values: Values { .init(xRequestedVerificationCode: xRequestedVerificationCode) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenLegalEntityContracts.API.Documents.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-requested-verification-code")
        public var xRequestedVerificationCode: String?

        public init(xRequestedVerificationCode: String? = nil) {
            self.xRequestedVerificationCode = xRequestedVerificationCode
        }
    }
}

extension AdyenLegalEntityContracts.API.Documents.Request.Update.TypeValue {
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

extension AdyenLegalEntityContracts.API.Documents.Request.Update {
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
