public import Adyen_Checkout_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenCheckoutContracts.API.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ headers: AdyenCheckoutContracts.API.Orders.Cancel.RequestValues.CallAsFunctionHeaders,
                _ request: AdyenCheckoutContracts.API.Orders.Cancel.RequestValues.CallAsFunction
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CancelOrderResponse
        }
    }
}

extension AdyenCheckoutContracts.API.Orders.Cancel: HTTP.Interface {}

extension AdyenCheckoutContracts.API.Orders.Cancel.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/orders/cancel"
        HTTP.Header.record(AdyenCheckoutContracts.API.Orders.Cancel.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Orders.Cancel.RequestValues.CallAsFunction.self)
    }
}

extension AdyenCheckoutContracts.API.Orders.Cancel {
    public enum RequestValues {}
}

extension AdyenCheckoutContracts.API.Orders.Cancel.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Orders.Cancel.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        public var order: Adyen.Checkout.EncryptedOrderData

        public init(merchantAccount: String, order: Adyen.Checkout.EncryptedOrderData) {
            self.merchantAccount = merchantAccount
            self.order = order
        }
    }
}

extension AdyenCheckoutContracts.API.Orders.Cancel.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Orders.Cancel.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
