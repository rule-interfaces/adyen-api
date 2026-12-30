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

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Executions: Executions.Interface, Sendable {
        public protocol Interface {
            func list(
                balanceAccountId: String,
                sweepId: String,
                _ query: AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PayoutSweepExecutions
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "sweeps"
        \.sweepId
        "executions"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalanceAccounts.Sweeps.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var results: String?
        public var limit: Int32?
        public var cursor: String?

        public init(results: String? = nil, limit: Int32? = nil, cursor: String? = nil) {
            self.results = results
            self.limit = limit
            self.cursor = cursor
        }
    }
}
