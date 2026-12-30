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

extension AdyenCheckoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var cancel: AdyenCheckoutContracts.API.Orders.Cancel { get }
            func create(
                _ headers: AdyenCheckoutContracts.API.Orders.Request.CreateHeaders,
                _ request: AdyenCheckoutContracts.API.Orders.Request.Create
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CreateOrderResponse
        }
    }
}

extension AdyenCheckoutContracts.API.Orders: HTTP.Interface {}

extension AdyenCheckoutContracts.API.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/orders"
        HTTP.Header.record(AdyenCheckoutContracts.API.Orders.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Orders.Request.Create.self)
    }
}

extension AdyenCheckoutContracts.API.Orders {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.Orders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("merchantAccount")
        public var merchantAccount: String
        public var reference: String
        @Named("expiresAt")
        public var expiresAt: String?

        public init(amount: Adyen.Checkout.Amount, merchantAccount: String, reference: String, expiresAt: String? = nil) {
            self.amount = amount
            self.merchantAccount = merchantAccount
            self.reference = reference
            self.expiresAt = expiresAt
        }
    }
}

extension AdyenCheckoutContracts.API.Orders.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Orders.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
