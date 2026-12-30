public import Adyen_Balance_Control_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenBalanceControlContracts.API.BalanceOverview.Companies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Balances: Balances.Interface, Sendable {
        public protocol Interface {
            func list(
                companyAccountCode: String,
                _ query: AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances.Request.ListQuery
            ) async throws(Adyen.Balance.Control.Failure) -> Adyen.Balance.Control.CompanyBalances
        }
    }
}

extension AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances: HTTP.Interface {}

extension AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "balance-control/api/v2/balanceOverview/companies"
        \.companyAccountCode
        "balances"
        HTTP.Query.form(AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances.Request.ListQuery.self)
    }
}

extension AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances {
    public enum Request {}
}

extension AdyenBalanceControlContracts.API.BalanceOverview.Companies.Balances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var currency: String

        public init(currency: String) {
            self.currency = currency
        }
    }
}
