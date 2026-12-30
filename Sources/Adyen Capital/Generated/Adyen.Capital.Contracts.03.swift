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
import JSON

extension AdyenCapitalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GrantOffers: GrantOffers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AdyenCapitalContracts.API.GrantOffers.Request.ListQuery) async throws(Adyen.Capital.Failure) -> Adyen.Capital.GrantOffers
            func get(id: String) async throws(Adyen.Capital.Failure) -> Adyen.Capital.GrantOffer
        }
    }
}

extension AdyenCapitalContracts.API.GrantOffers: HTTP.Interface {}

extension AdyenCapitalContracts.API.GrantOffers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "capital/v1/grantOffers"
        HTTP.Query.form(AdyenCapitalContracts.API.GrantOffers.Request.ListQuery.self)
    }
}

extension AdyenCapitalContracts.API.GrantOffers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "capital/v1/grantOffers"
        \.id
    }
}

extension AdyenCapitalContracts.API.GrantOffers {
    public enum Request {}
}

extension AdyenCapitalContracts.API.GrantOffers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String

        public init(accountHolderId: String) {
            self.accountHolderId = accountHolderId
        }
    }
}
