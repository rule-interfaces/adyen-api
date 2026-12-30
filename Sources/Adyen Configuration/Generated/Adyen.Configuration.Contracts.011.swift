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

extension AdyenConfigurationContracts.API.BalanceAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentInstruments: PaymentInstruments.Interface, Sendable {
        public protocol Interface {
            func list(
                balanceAccountId: String,
                _ query: AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments.Request.ListQuery
            ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaginatedPaymentInstrumentsResponse
        }
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments: HTTP.Interface {}

extension AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/balanceAccounts"
        \.balanceAccountId
        "paymentInstruments"
        HTTP.Query.form(AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.BalanceAccounts.PaymentInstruments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int32?
        public var limit: Int32?
        public var status: String?

        public init(offset: Int32? = nil, limit: Int32? = nil, status: String? = nil) {
            self.offset = offset
            self.limit = limit
            self.status = status
        }
    }
}
