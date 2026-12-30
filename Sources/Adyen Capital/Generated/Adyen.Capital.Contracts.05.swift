public import Adyen_Capital_Types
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

extension AdyenCapitalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Grants: Grants.Interface, Sendable {
        public protocol Interface {
            var disbursements: AdyenCapitalContracts.API.Grants.Disbursements { get }
            func list(_ query: AdyenCapitalContracts.API.Grants.Request.ListQuery) async throws(Adyen.Capital.Failure) -> Adyen.Capital.Grants
            func create(_ request: AdyenCapitalContracts.API.Grants.Request.Create) async throws(Adyen.Capital.Failure) -> Adyen.Capital.Grant
            func get(grantId: String) async throws(Adyen.Capital.Failure) -> Adyen.Capital.Grant
        }
    }
}

extension AdyenCapitalContracts.API.Grants: HTTP.Interface {}

extension AdyenCapitalContracts.API.Grants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "capital/v1/grants"
        HTTP.Query.form(AdyenCapitalContracts.API.Grants.Request.ListQuery.self)
    }
}

extension AdyenCapitalContracts.API.Grants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "capital/v1/grants"
        HTTP.Body.json(AdyenCapitalContracts.API.Grants.Request.Create.self)
    }
}

extension AdyenCapitalContracts.API.Grants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "capital/v1/grants"
        \.grantId
    }
}

extension AdyenCapitalContracts.API.Grants {
    public enum Request {}
}

extension AdyenCapitalContracts.API.Grants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("counterpartyAccountHolderId")
        public var counterpartyAccountHolderId: String

        public init(counterpartyAccountHolderId: String) {
            self.counterpartyAccountHolderId = counterpartyAccountHolderId
        }
    }
}

extension AdyenCapitalContracts.API.Grants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("grantAccountId")
        public var grantAccountId: String
        @Named("grantOfferId")
        public var grantOfferId: String
        public var counterparty: Adyen.Capital.GrantInfoCounterparty?

        public init(grantAccountId: String, grantOfferId: String, counterparty: Adyen.Capital.GrantInfoCounterparty? = nil) {
            self.grantAccountId = grantAccountId
            self.grantOfferId = grantOfferId
            self.counterparty = counterparty
        }
    }
}
