public import Adyen_Raise_Disputes_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenRaiseDisputesContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disputes: Disputes.Interface, Sendable {
        public protocol Interface {
            var attachments: AdyenRaiseDisputesContracts.API.Disputes.Attachments { get }
            func list(_ query: AdyenRaiseDisputesContracts.API.Disputes.Request.ListQuery) async throws(Adyen.Raise.Disputes.Failure) -> [[Adyen.Raise.Disputes.DisputeResponse]]
            func create(_ request: AdyenRaiseDisputesContracts.API.Disputes.Request.Create) async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.DisputeResponse
            func get(disputeId: String) async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.DisputeResponse
            func update(disputeId: String, _ request: AdyenRaiseDisputesContracts.API.Disputes.Request.Update) async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.DisputeResponse
        }
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes: HTTP.Interface {}

extension AdyenRaiseDisputesContracts.API.Disputes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/api/v4/disputes"
        HTTP.Query.form(AdyenRaiseDisputesContracts.API.Disputes.Request.ListQuery.self)
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "btl/api/v4/disputes"
        HTTP.Body.json(AdyenRaiseDisputesContracts.API.Disputes.Request.Create.self)
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/api/v4/disputes"
        \.disputeId
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "btl/api/v4/disputes"
        \.disputeId
        HTTP.Body.json(AdyenRaiseDisputesContracts.API.Disputes.Request.Update.self)
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes {
    public enum Request {}
}

extension AdyenRaiseDisputesContracts.API.Disputes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: String?
        @Named("paymentInstrument")
        public var paymentInstrument: String?
        @Named("createdSince")
        public var createdSince: String?
        @Named("createdUntil")
        public var createdUntil: String?
        public var offset: String?
        public var limit: String?

        public init(status: String? = nil, paymentInstrument: String? = nil, createdSince: String? = nil, createdUntil: String? = nil, offset: String? = nil, limit: String? = nil) {
            self.status = status
            self.paymentInstrument = paymentInstrument
            self.createdSince = createdSince
            self.createdUntil = createdUntil
            self.offset = offset
            self.limit = limit
        }
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("transactionId")
        public var transactionId: String
        public var type: String
        @Named("cancelledInfo")
        public var cancelledInfo: Adyen.Raise.Disputes.CancelledInfo?
        public var description: String?
        @Named("disputedAmount")
        public var disputedAmount: Adyen.Raise.Disputes.Amount?
        @Named("duplicateInfo")
        public var duplicateInfo: Adyen.Raise.Disputes.DuplicateInfo?
        @Named("fraudInfo")
        public var fraudInfo: Adyen.Raise.Disputes.FraudInfo?
        @Named("notAsDescribedInfo")
        public var notAsDescribedInfo: Adyen.Raise.Disputes.NotAsDescribedInfo?
        @Named("notDeliveredInfo")
        public var notDeliveredInfo: Adyen.Raise.Disputes.NotDeliveredInfo?
        @Named("otherInfo")
        public var otherInfo: Adyen.Raise.Disputes.OtherInfo?
        public var status: AdyenRaiseDisputesContracts.API.Disputes.Request.Create.Status?

        @inline(never)
        public init(
            transactionId: String,
            type: String,
            cancelledInfo: Adyen.Raise.Disputes.CancelledInfo? = nil,
            description: String? = nil,
            disputedAmount: Adyen.Raise.Disputes.Amount? = nil,
            duplicateInfo: Adyen.Raise.Disputes.DuplicateInfo? = nil,
            fraudInfo: Adyen.Raise.Disputes.FraudInfo? = nil,
            notAsDescribedInfo: Adyen.Raise.Disputes.NotAsDescribedInfo? = nil,
            notDeliveredInfo: Adyen.Raise.Disputes.NotDeliveredInfo? = nil,
            otherInfo: Adyen.Raise.Disputes.OtherInfo? = nil,
            status: AdyenRaiseDisputesContracts.API.Disputes.Request.Create.Status? = nil
        ) {
            self.transactionId = transactionId
            self.type = type
            self.cancelledInfo = cancelledInfo
            self.description = description
            self.disputedAmount = disputedAmount
            self.duplicateInfo = duplicateInfo
            self.fraudInfo = fraudInfo
            self.notAsDescribedInfo = notAsDescribedInfo
            self.notDeliveredInfo = notDeliveredInfo
            self.otherInfo = otherInfo
            self.status = status
        }
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("cancelledInfo")
        public var cancelledInfo: Adyen.Raise.Disputes.CancelledInfoUpdate?
        @Named("duplicateInfo")
        public var duplicateInfo: Adyen.Raise.Disputes.PatchableDuplicateInfo?
        @Named("fraudInfo")
        public var fraudInfo: Adyen.Raise.Disputes.PatchableFraudInfo?
        @Named("notAsDescribedInfo")
        public var notAsDescribedInfo: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate?
        @Named("notDeliveredInfo")
        public var notDeliveredInfo: Adyen.Raise.Disputes.PatchableNotDeliveredInfo?
        @Named("otherInfo")
        public var otherInfo: Adyen.Raise.Disputes.PatchableOtherInfo?
        public var status: AdyenRaiseDisputesContracts.API.Disputes.Request.Update.Status?

        @inline(never)
        public init(
            cancelledInfo: Adyen.Raise.Disputes.CancelledInfoUpdate? = nil,
            duplicateInfo: Adyen.Raise.Disputes.PatchableDuplicateInfo? = nil,
            fraudInfo: Adyen.Raise.Disputes.PatchableFraudInfo? = nil,
            notAsDescribedInfo: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate? = nil,
            notDeliveredInfo: Adyen.Raise.Disputes.PatchableNotDeliveredInfo? = nil,
            otherInfo: Adyen.Raise.Disputes.PatchableOtherInfo? = nil,
            status: AdyenRaiseDisputesContracts.API.Disputes.Request.Update.Status? = nil
        ) {
            self.cancelledInfo = cancelledInfo
            self.duplicateInfo = duplicateInfo
            self.fraudInfo = fraudInfo
            self.notAsDescribedInfo = notAsDescribedInfo
            self.notDeliveredInfo = notDeliveredInfo
            self.otherInfo = otherInfo
            self.status = status
        }
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "submitted": .submitted
            case "chargeback": .chargeback
            case "secondPresentment": .secondPresentment
            case "won": .won
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .submitted: "submitted"
        case .chargeback: "chargeback"
        case .secondPresentment: "secondPresentment"
        case .won: "won"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case submitted
        case chargeback
        case secondPresentment
        case won
        case closed
        case other(String)
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "submitted": .submitted
            case "chargeback": .chargeback
            case "secondPresentment": .secondPresentment
            case "won": .won
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .submitted: "submitted"
        case .chargeback: "chargeback"
        case .secondPresentment: "secondPresentment"
        case .won: "won"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension AdyenRaiseDisputesContracts.API.Disputes.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case submitted
        case chargeback
        case secondPresentment
        case won
        case closed
        case other(String)
    }
}
