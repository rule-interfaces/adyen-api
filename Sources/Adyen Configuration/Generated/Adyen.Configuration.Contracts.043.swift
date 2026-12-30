public import Adyen_Configuration_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenConfigurationContracts.API.BalancePlatforms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountHolders: AccountHolders.Interface, Sendable {
        public protocol Interface {
            func list(
                balancePlatformId: String,
                _ query: AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaginatedAccountHoldersResponse
        }
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balancePlatforms"
        \.balancePlatformId
        "accountHolders"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalancePlatforms.AccountHolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int32?
        public var limit: Int32?

        public init(offset: Int32? = nil, limit: Int32? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}
