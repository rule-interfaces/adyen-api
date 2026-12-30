public import Adyen_Transfers_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension AdyenTransfersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AdyenTransfersContracts.API.Transactions.Request.ListQuery) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.TransactionSearchResponse
            func get(id: String) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.Transaction
        }
    }
}

extension AdyenTransfersContracts.API.Transactions: HTTP.Interface {}

extension AdyenTransfersContracts.API.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/v4/transactions"
        HTTP.Query.form(AdyenTransfersContracts.API.Transactions.Request.ListQuery.self)
    }
}

extension AdyenTransfersContracts.API.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/v4/transactions"
        \.id
    }
}

extension AdyenTransfersContracts.API.Transactions {
    public enum Request {}
}

extension AdyenTransfersContracts.API.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("createdSince")
        public var createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("createdUntil")
        public var createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        @Named("accountHolderId")
        public var accountHolderId: String?
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        public var cursor: String?
        @Named("sortOrder")
        public var sortOrder: AdyenTransfersContracts.API.Transactions.Request.ListQuery.SortOrder?
        public var limit: Int32?

        public init(
            createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            balancePlatform: String? = nil,
            paymentInstrumentId: String? = nil,
            accountHolderId: String? = nil,
            balanceAccountId: String? = nil,
            cursor: String? = nil,
            sortOrder: AdyenTransfersContracts.API.Transactions.Request.ListQuery.SortOrder? = nil,
            limit: Int32? = nil
        ) {
            self.createdSince = createdSince
            self.createdUntil = createdUntil
            self.balancePlatform = balancePlatform
            self.paymentInstrumentId = paymentInstrumentId
            self.accountHolderId = accountHolderId
            self.balanceAccountId = balanceAccountId
            self.cursor = cursor
            self.sortOrder = sortOrder
            self.limit = limit
        }
    }
}

extension AdyenTransfersContracts.API.Transactions.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension AdyenTransfersContracts.API.Transactions.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
