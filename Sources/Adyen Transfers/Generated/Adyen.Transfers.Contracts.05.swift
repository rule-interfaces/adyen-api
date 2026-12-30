public import Adyen_Transfers_Types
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
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AdyenTransfersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transfers: Transfers.Interface, Sendable {
        public protocol Interface {
            var approve: AdyenTransfersContracts.API.Transfers.Approve { get }
            var cancel: AdyenTransfersContracts.API.Transfers.Cancel { get }
            func list(_ query: AdyenTransfersContracts.API.Transfers.Request.ListQuery) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.FindTransfersResponse
            func create(
                _ headers: AdyenTransfersContracts.API.Transfers.Request.CreateHeaders,
                _ request: AdyenTransfersContracts.API.Transfers.Request.Create
            ) async throws(Adyen.Transfers.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Transfers.Transfer>
            func returnFunds(
                transferId: String,
                _ headers: AdyenTransfersContracts.API.Transfers.Request.ReturnFundsHeaders,
                _ request: AdyenTransfersContracts.API.Transfers.Request.ReturnFunds
            ) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.ReturnTransferResponse
            func get(transferId: String) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.TransferData
        }
    }
}

extension AdyenTransfersContracts.API.Transfers: HTTP.Interface {}

extension AdyenTransfersContracts.API.Transfers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/v4/transfers"
        HTTP.Query.form(AdyenTransfersContracts.API.Transfers.Request.ListQuery.self)
    }
}

extension AdyenTransfersContracts.API.Transfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "btl/v4/transfers"
        HTTP.Header.record(AdyenTransfersContracts.API.Transfers.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenTransfersContracts.API.Transfers.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Transfers.Transfer.Codec>>, Adyen.Transfers.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Transfers.Transfer.coder)), or: Adyen.Transfers.Failure.refusal)
    }
}

extension AdyenTransfersContracts.API.Transfers.ReturnFunds: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "btl/v4/transfers"
        \.transferId
        "returns"
        HTTP.Header.record(AdyenTransfersContracts.API.Transfers.Request.ReturnFundsHeaders.self)
        HTTP.Body.json(AdyenTransfersContracts.API.Transfers.Request.ReturnFunds.self)
    }
}

extension AdyenTransfersContracts.API.Transfers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/v4/transfers"
        \.transferId
    }
}

extension AdyenTransfersContracts.API.Transfers {
    public enum Request {}
}

extension AdyenTransfersContracts.API.Transfers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("createdSince")
        public var createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdUntil")
        public var createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("accountHolderId")
        public var accountHolderId: String?
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        public var reference: String?
        public var category: AdyenTransfersContracts.API.Transfers.Request.ListQuery.Category?
        @Named("sortOrder")
        public var sortOrder: AdyenTransfersContracts.API.Transfers.Request.ListQuery.SortOrder?
        public var cursor: String?
        public var limit: Int32?

        public init(
            createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            balancePlatform: String? = nil,
            accountHolderId: String? = nil,
            balanceAccountId: String? = nil,
            paymentInstrumentId: String? = nil,
            reference: String? = nil,
            category: AdyenTransfersContracts.API.Transfers.Request.ListQuery.Category? = nil,
            sortOrder: AdyenTransfersContracts.API.Transfers.Request.ListQuery.SortOrder? = nil,
            cursor: String? = nil,
            limit: Int32? = nil
        ) {
            self.createdSince = createdSince
            self.createdUntil = createdUntil
            self.balancePlatform = balancePlatform
            self.accountHolderId = accountHolderId
            self.balanceAccountId = balanceAccountId
            self.paymentInstrumentId = paymentInstrumentId
            self.reference = reference
            self.category = category
            self.sortOrder = sortOrder
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?
        public var wwwAuthenticate: String?

        public init(idempotencyKey: String? = nil, wwwAuthenticate: String? = nil) {
            self.idempotencyKey = idempotencyKey
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Transfers.Amount
        public var category: AdyenTransfersContracts.API.Transfers.Request.Create.Category
        public var counterparty: Adyen.Transfers.CounterpartyInfoV3
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        public var description: String?
        @Named("executionDate")
        public var executionDate: Adyen.Transfers.ExecutionDate?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        public var priorities: [AdyenTransfersContracts.API.Transfers.Request.Create.Priorities]?
        public var priority: AdyenTransfersContracts.API.Transfers.Request.Create.Priority?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        public var review: Adyen.Transfers.TransferRequestReview?
        public var type: AdyenTransfersContracts.API.Transfers.Request.Create.TypeValue?
        @Named("ultimateParty")
        public var ultimateParty: Adyen.Transfers.UltimatePartyIdentification?

        @inline(never)
        public init(
            amount: Adyen.Transfers.Amount,
            category: AdyenTransfersContracts.API.Transfers.Request.Create.Category,
            counterparty: Adyen.Transfers.CounterpartyInfoV3,
            balanceAccountId: String? = nil,
            description: String? = nil,
            executionDate: Adyen.Transfers.ExecutionDate? = nil,
            paymentInstrumentId: String? = nil,
            priorities: [AdyenTransfersContracts.API.Transfers.Request.Create.Priorities]? = nil,
            priority: AdyenTransfersContracts.API.Transfers.Request.Create.Priority? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            review: Adyen.Transfers.TransferRequestReview? = nil,
            type: AdyenTransfersContracts.API.Transfers.Request.Create.TypeValue? = nil,
            ultimateParty: Adyen.Transfers.UltimatePartyIdentification? = nil
        ) {
            self.amount = amount
            self.category = category
            self.counterparty = counterparty
            self.balanceAccountId = balanceAccountId
            self.description = description
            self.executionDate = executionDate
            self.paymentInstrumentId = paymentInstrumentId
            self.priorities = priorities
            self.priority = priority
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.review = review
            self.type = type
            self.ultimateParty = ultimateParty
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request {
    public struct ReturnFundsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnFunds: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Transfers.Amount
        public var reference: String?

        public init(amount: Adyen.Transfers.Amount, reference: String? = nil) {
            self.amount = amount
            self.reference = reference
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.ListQuery.Category {
    public var description: String { rawValue }
}

extension AdyenTransfersContracts.API.Transfers.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AdyenTransfersContracts.API.Transfers.Request.ListQuery {
    public enum Category: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bank
        case card
        case grants
        case interest
        case `internal`
        case issuedCard
        case migration
        case platformPayment
        case topUp
        case upgrade
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key", "WWW-Authenticate"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey, wwwAuthenticate: values.wwwAuthenticate)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey, wwwAuthenticate: wwwAuthenticate) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenTransfersContracts.API.Transfers.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?
        @Named("WWW-Authenticate")
        public var wwwAuthenticate: String?

        public init(idempotencyKey: String? = nil, wwwAuthenticate: String? = nil) {
            self.idempotencyKey = idempotencyKey
            self.wwwAuthenticate = wwwAuthenticate
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.Create.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bank": .bank
            case "card": .card
            case "internal": .`internal`
            case "issuedCard": .issuedCard
            case "platformPayment": .platformPayment
            case "topUp": .topUp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bank: "bank"
        case .card: "card"
        case .`internal`: "internal"
        case .issuedCard: "issuedCard"
        case .platformPayment: "platformPayment"
        case .topUp: "topUp"
        case .other(let value): value
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.Create.Priorities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "crossBorder": .crossBorder
            case "fast": .fast
            case "instant": .instant
            case "internal": .`internal`
            case "regular": .regular
            case "wire": .wire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossBorder: "crossBorder"
        case .fast: "fast"
        case .instant: "instant"
        case .`internal`: "internal"
        case .regular: "regular"
        case .wire: "wire"
        case .other(let value): value
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.Create.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "crossBorder": .crossBorder
            case "fast": .fast
            case "instant": .instant
            case "internal": .`internal`
            case "regular": .regular
            case "wire": .wire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossBorder: "crossBorder"
        case .fast: "fast"
        case .instant: "instant"
        case .`internal`: "internal"
        case .regular: "regular"
        case .wire: "wire"
        case .other(let value): value
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bankTransfer": .bankTransfer
            case "internalTransfer": .internalTransfer
            case "internalDirectDebit": .internalDirectDebit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bankTransfer: "bankTransfer"
        case .internalTransfer: "internalTransfer"
        case .internalDirectDebit: "internalDirectDebit"
        case .other(let value): value
        }
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.Create {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bank
        case card
        case `internal`
        case issuedCard
        case platformPayment
        case topUp
        case other(String)
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.Create {
    public enum Priorities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossBorder
        case fast
        case instant
        case `internal`
        case regular
        case wire
        case other(String)
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.Create {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossBorder
        case fast
        case instant
        case `internal`
        case regular
        case wire
        case other(String)
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bankTransfer
        case internalTransfer
        case internalDirectDebit
        case other(String)
    }
}

extension AdyenTransfersContracts.API.Transfers.Request.ReturnFundsHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenTransfersContracts.API.Transfers.Request.ReturnFundsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
