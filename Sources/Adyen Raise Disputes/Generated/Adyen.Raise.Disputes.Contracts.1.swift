public import Adyen_Raise_Disputes_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenRaiseDisputesContracts.API.Disputes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func list(disputeId: String) async throws(Adyen.Raise.Disputes.Failure) -> [Adyen.Raise.Disputes.DisputeAttachment]
            func create(
                disputeId: String,
                _ request: AdyenRaiseDisputesContracts.API.Disputes.Attachments.Request.Create
            ) async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.AttachDocumentResponse
            func get(disputeId: String, attachmentId: String) async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.DisputeAttachment
            func delete(disputeId: String, attachmentId: String) async throws(Adyen.Raise.Disputes.Failure)
        }
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Attachments: HTTP.Interface {}

extension AdyenRaiseDisputesContracts.API.Disputes.Attachments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/api/v4/disputes"
        \.disputeId
        "attachments"
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Attachments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "btl/api/v4/disputes"
        \.disputeId
        "attachments"
        HTTP.Body.json(AdyenRaiseDisputesContracts.API.Disputes.Attachments.Request.Create.self)
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Attachments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/api/v4/disputes"
        \.disputeId
        "attachments"
        \.attachmentId
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Attachments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "btl/api/v4/disputes"
        \.disputeId
        "attachments"
        \.attachmentId
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Attachments {
    public enum Request {}
}

extension AdyenRaiseDisputesContracts.API.Disputes.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("attachmentType")
        public var attachmentType: AdyenRaiseDisputesContracts.API.Disputes.Attachments.Request.Create.AttachmentType
        public var content: String
        @Named("fileName")
        public var fileName: String
        public var id: String?

        public init(attachmentType: AdyenRaiseDisputesContracts.API.Disputes.Attachments.Request.Create.AttachmentType, content: String, fileName: String, id: String? = nil) {
            self.attachmentType = attachmentType
            self.content = content
            self.fileName = fileName
            self.id = id
        }
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Attachments.Request.Create.AttachmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "receipt": .receipt
            case "correspondence": .correspondence
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .receipt: "receipt"
        case .correspondence: "correspondence"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Attachments.Request.Create {
    public enum AttachmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case receipt
        case correspondence
        case other
        case otherValue(String)
    }
}
