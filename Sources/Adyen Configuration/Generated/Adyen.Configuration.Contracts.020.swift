public import Adyen_Configuration_Types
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

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GrantOffers: GrantOffers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AdyenConfigurationContracts.API.GrantOffers.Request.ListQuery) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.GrantOffers
            func get(grantOfferId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.GrantOffer
        }
    }
}

extension AdyenConfigurationContracts.API.GrantOffers: HTTP.Interface {}

extension AdyenConfigurationContracts.API.GrantOffers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/grantOffers"
        HTTP.Query.form(AdyenConfigurationContracts.API.GrantOffers.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.GrantOffers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/grantOffers"
        \.grantOfferId
    }
}

extension AdyenConfigurationContracts.API.GrantOffers {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.GrantOffers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String

        public init(accountHolderId: String) {
            self.accountHolderId = accountHolderId
        }
    }
}
