public import Adyen_Payments_App_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenPaymentsAppContracts.API.Merchants.Stores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentsApps: PaymentsApps.Interface, Sendable {
        public protocol Interface {
            func list(
                merchantId: String,
                storeId: String,
                _ query: AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps.Request.ListQuery
            ) async throws(Adyen.Payments.App.Failure) -> Adyen.Payments.App.PaymentsAppResponse
        }
    }
}

extension AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps: HTTP.Interface {}

extension AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/merchants"
        \.merchantId
        "stores"
        \.storeId
        "paymentsApps"
        HTTP.Query.form(AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps.Request.ListQuery.self)
    }
}

extension AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps {
    public enum Request {}
}

extension AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var statuses: String?
        public var limit: Int32?
        public var offset: Int64?

        public init(statuses: String? = nil, limit: Int32? = nil, offset: Int64? = nil) {
            self.statuses = statuses
            self.limit = limit
            self.offset = offset
        }
    }
}
