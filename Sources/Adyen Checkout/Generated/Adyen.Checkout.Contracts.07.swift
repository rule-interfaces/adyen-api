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
    public struct Forward: Forward.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ headers: AdyenCheckoutContracts.API.Forward.RequestValues.CallAsFunctionHeaders,
                _ request: AdyenCheckoutContracts.API.Forward.RequestValues.CallAsFunction
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CheckoutForwardResponse
        }
    }
}

extension AdyenCheckoutContracts.API.Forward: HTTP.Interface {}

extension AdyenCheckoutContracts.API.Forward.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/forward"
        HTTP.Header.record(AdyenCheckoutContracts.API.Forward.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Forward.RequestValues.CallAsFunction.self)
    }
}

extension AdyenCheckoutContracts.API.Forward {
    public enum RequestValues {}
}

extension AdyenCheckoutContracts.API.Forward.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Forward.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("baseUrl")
        public var baseUrl: String
        @Named("merchantAccount")
        public var merchantAccount: String
        public var request: Adyen.Checkout.CheckoutOutgoingForwardRequest
        public var amount: Adyen.Checkout.Amount?
        @Named("merchantReference")
        public var merchantReference: String?
        public var options: Adyen.Checkout.CheckoutForwardRequestOptions?
        @Named("paymentMethod")
        public var paymentMethod: Adyen.Checkout.CheckoutForwardRequestCard?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            baseUrl: String,
            merchantAccount: String,
            request: Adyen.Checkout.CheckoutOutgoingForwardRequest,
            amount: Adyen.Checkout.Amount? = nil,
            merchantReference: String? = nil,
            options: Adyen.Checkout.CheckoutForwardRequestOptions? = nil,
            paymentMethod: Adyen.Checkout.CheckoutForwardRequestCard? = nil,
            shopperReference: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.baseUrl = baseUrl
            self.merchantAccount = merchantAccount
            self.request = request
            self.amount = amount
            self.merchantReference = merchantReference
            self.options = options
            self.paymentMethod = paymentMethod
            self.shopperReference = shopperReference
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension AdyenCheckoutContracts.API.Forward.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Forward.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
