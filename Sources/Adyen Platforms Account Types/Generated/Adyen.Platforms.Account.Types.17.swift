import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentDetail: Hashable, Sendable, JSON.Coded {
        @Named("documentType")
        public var documentType: Adyen.Platforms.Account.DocumentDetail.DocumentType
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        public var description: String?
        public var filename: String?
        @Named("legalArrangementCode")
        public var legalArrangementCode: String?
        @Named("legalArrangementEntityCode")
        public var legalArrangementEntityCode: String?
        @Named("shareholderCode")
        public var shareholderCode: String?
        @Named("signatoryCode")
        public var signatoryCode: String?

        public init(
            documentType: Adyen.Platforms.Account.DocumentDetail.DocumentType,
            accountHolderCode: String? = nil,
            bankAccountUuid: String? = nil,
            description: String? = nil,
            filename: String? = nil,
            legalArrangementCode: String? = nil,
            legalArrangementEntityCode: String? = nil,
            shareholderCode: String? = nil,
            signatoryCode: String? = nil
        ) {
            self.documentType = documentType
            self.accountHolderCode = accountHolderCode
            self.bankAccountUuid = bankAccountUuid
            self.description = description
            self.filename = filename
            self.legalArrangementCode = legalArrangementCode
            self.legalArrangementEntityCode = legalArrangementEntityCode
            self.shareholderCode = shareholderCode
            self.signatoryCode = signatoryCode
        }
    }
}

extension Adyen.Platforms.Account.DocumentDetail.DocumentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BANK_STATEMENT": .bankStatement
            case "BSN": .bsn
            case "COMPANY_REGISTRATION_SCREENING": .companyRegistrationScreening
            case "CONSTITUTIONAL_DOCUMENT": .constitutionalDocument
            case "DRIVING_LICENCE": .drivingLicence
            case "DRIVING_LICENCE_BACK": .drivingLicenceBack
            case "DRIVING_LICENCE_FRONT": .drivingLicenceFront
            case "ID_CARD": .idCard
            case "ID_CARD_BACK": .idCardBack
            case "ID_CARD_FRONT": .idCardFront
            case "PASSPORT": .passport
            case "PROOF_OF_RESIDENCY": .proofOfResidency
            case "SSN": .ssn
            case "SUPPORTING_DOCUMENTS": .supportingDocuments
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankStatement: "BANK_STATEMENT"
        case .bsn: "BSN"
        case .companyRegistrationScreening: "COMPANY_REGISTRATION_SCREENING"
        case .constitutionalDocument: "CONSTITUTIONAL_DOCUMENT"
        case .drivingLicence: "DRIVING_LICENCE"
        case .drivingLicenceBack: "DRIVING_LICENCE_BACK"
        case .drivingLicenceFront: "DRIVING_LICENCE_FRONT"
        case .idCard: "ID_CARD"
        case .idCardBack: "ID_CARD_BACK"
        case .idCardFront: "ID_CARD_FRONT"
        case .passport: "PASSPORT"
        case .proofOfResidency: "PROOF_OF_RESIDENCY"
        case .ssn: "SSN"
        case .supportingDocuments: "SUPPORTING_DOCUMENTS"
        case .other(let value): value
        }
    }
}

extension Adyen.Platforms.Account.DocumentDetail {
    public enum DocumentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankStatement
        case bsn
        case companyRegistrationScreening
        case constitutionalDocument
        case drivingLicence
        case drivingLicenceBack
        case drivingLicenceFront
        case idCard
        case idCardBack
        case idCardFront
        case passport
        case proofOfResidency
        case ssn
        case supportingDocuments
        case other(String)
    }
}
