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

extension AdyenConfigurationContracts.API.AccountHolders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BalanceAccounts: BalanceAccounts.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaginatedBalanceAccountsResponse
        }
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts: HTTP.Interface {}

extension AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/accountHolders"
        \.id
        "balanceAccounts"
        HTTP.Query.form(AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.AccountHolders.BalanceAccounts.Request {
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
