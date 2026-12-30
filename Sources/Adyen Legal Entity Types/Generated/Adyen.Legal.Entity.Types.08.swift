import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAcceptedTermsOfServiceDocumentResponse: Hashable, Sendable, JSON.Coded {
        public var document: IETF.RFC.`4648`.Base64.Bytes?
        public var id: String?
        @Named("termsOfServiceAcceptanceReference")
        public var termsOfServiceAcceptanceReference: String?
        @Named("termsOfServiceDocumentFormat")
        public var termsOfServiceDocumentFormat: Adyen.Legal.Entity.GetAcceptedTermsOfServiceDocumentResponse.TermsOfServiceDocumentFormat?

        public init(
            document: IETF.RFC.`4648`.Base64.Bytes? = nil,
            id: String? = nil,
            termsOfServiceAcceptanceReference: String? = nil,
            termsOfServiceDocumentFormat: Adyen.Legal.Entity.GetAcceptedTermsOfServiceDocumentResponse.TermsOfServiceDocumentFormat? = nil
        ) {
            self.document = document
            self.id = id
            self.termsOfServiceAcceptanceReference = termsOfServiceAcceptanceReference
            self.termsOfServiceDocumentFormat = termsOfServiceDocumentFormat
        }
    }
}

extension Adyen.Legal.Entity.GetAcceptedTermsOfServiceDocumentResponse.TermsOfServiceDocumentFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JSON": .json
            case "PDF": .pdf
            case "TXT": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "JSON"
        case .pdf: "PDF"
        case .txt: "TXT"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.GetAcceptedTermsOfServiceDocumentResponse {
    public enum TermsOfServiceDocumentFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case pdf
        case txt
        case other(String)
    }
}
