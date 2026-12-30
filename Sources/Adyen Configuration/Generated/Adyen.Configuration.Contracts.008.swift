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

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Executions: Executions.Interface, Sendable {
        public protocol Interface {
            func list(
                balanceAccountId: String,
                id: String,
                _ query: AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PayoutScheduleExecutions
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "payoutSchedules"
        \.id
        "executions"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PayoutSchedules.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int32
        public var results: String?
        public var limit: Int32?

        public init(offset: Int32, results: String? = nil, limit: Int32? = nil) {
            self.offset = offset
            self.results = results
            self.limit = limit
        }
    }
}
