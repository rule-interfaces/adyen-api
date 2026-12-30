public import Adyen_Transfers_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenTransfersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grants: Grants.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AdyenTransfersContracts.API.Grants.Request.ListQuery) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.CapitalGrants
            func create(
                _ headers: AdyenTransfersContracts.API.Grants.Request.CreateHeaders,
                _ request: AdyenTransfersContracts.API.Grants.Request.Create
            ) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.CapitalGrant
            func get(id: String) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.CapitalGrant
        }
    }
}

extension AdyenTransfersContracts.API.Grants: HTTP.Interface {}

extension AdyenTransfersContracts.API.Grants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/v4/grants"
        HTTP.Query.form(AdyenTransfersContracts.API.Grants.Request.ListQuery.self)
    }
}

extension AdyenTransfersContracts.API.Grants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "btl/v4/grants"
        HTTP.Header.record(AdyenTransfersContracts.API.Grants.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenTransfersContracts.API.Grants.Request.Create.self)
    }
}

extension AdyenTransfersContracts.API.Grants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "btl/v4/grants"
        \.id
    }
}

extension AdyenTransfersContracts.API.Grants {
    public enum Request {}
}

extension AdyenTransfersContracts.API.Grants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("counterpartyAccountHolderId")
        public var counterpartyAccountHolderId: String?

        public init(counterpartyAccountHolderId: String? = nil) {
            self.counterpartyAccountHolderId = counterpartyAccountHolderId
        }
    }
}

extension AdyenTransfersContracts.API.Grants.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenTransfersContracts.API.Grants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("grantAccountId")
        public var grantAccountId: String
        @Named("grantOfferId")
        public var grantOfferId: String
        public var counterparty: Adyen.Transfers.GrantInfoCounterparty?

        public init(grantAccountId: String, grantOfferId: String, counterparty: Adyen.Transfers.GrantInfoCounterparty? = nil) {
            self.grantAccountId = grantAccountId
            self.grantOfferId = grantOfferId
            self.counterparty = counterparty
        }
    }
}

extension AdyenTransfersContracts.API.Grants.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenTransfersContracts.API.Grants.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
