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
    public struct Cancels: Cancels.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AdyenCheckoutContracts.API.Cancels.Request.CreateHeaders,
                _ request: AdyenCheckoutContracts.API.Cancels.Request.Create
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.StandalonePaymentCancelResponse
        }
    }
}

extension AdyenCheckoutContracts.API.Cancels: HTTP.Interface {}

extension AdyenCheckoutContracts.API.Cancels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/cancels"
        HTTP.Header.record(AdyenCheckoutContracts.API.Cancels.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Cancels.Request.Create.self)
    }
}

extension AdyenCheckoutContracts.API.Cancels {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.Cancels.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Cancels.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentReference")
        public var paymentReference: String
        @Named("applicationInfo")
        public var applicationInfo: Adyen.Checkout.ApplicationInfo?
        public var reference: String?

        public init(merchantAccount: String, paymentReference: String, applicationInfo: Adyen.Checkout.ApplicationInfo? = nil, reference: String? = nil) {
            self.merchantAccount = merchantAccount
            self.paymentReference = paymentReference
            self.applicationInfo = applicationInfo
            self.reference = reference
        }
    }
}

extension AdyenCheckoutContracts.API.Cancels.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Cancels.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
