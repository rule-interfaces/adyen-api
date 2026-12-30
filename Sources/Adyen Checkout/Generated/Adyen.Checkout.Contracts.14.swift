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

extension AdyenCheckoutContracts.API.Payments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Details: Details.Interface, Sendable {
        public protocol Interface {
            func submit(
                _ headers: AdyenCheckoutContracts.API.Payments.Details.Request.SubmitHeaders,
                _ request: AdyenCheckoutContracts.API.Payments.Details.Request.Submit
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentDetailsResponse
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Details: HTTP.Interface {}

extension AdyenCheckoutContracts.API.Payments.Details.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/payments/details"
        HTTP.Header.record(AdyenCheckoutContracts.API.Payments.Details.Request.SubmitHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Payments.Details.Request.Submit.self)
    }
}

extension AdyenCheckoutContracts.API.Payments.Details {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.Payments.Details.Request {
    public struct SubmitHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Details.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Submit: Hashable, Sendable, JSON.Coded {
        public var details: Adyen.Checkout.PaymentCompletionDetails
        @Named("authenticationData")
        public var authenticationData: Adyen.Checkout.DetailsRequestAuthenticationData?
        @Named("paymentData")
        public var paymentData: String?
        @Named("threeDSAuthenticationOnly")
        public var threeDsAuthenticationOnly: Bool?

        public init(
            details: Adyen.Checkout.PaymentCompletionDetails,
            authenticationData: Adyen.Checkout.DetailsRequestAuthenticationData? = nil,
            paymentData: String? = nil,
            threeDsAuthenticationOnly: Bool? = nil
        ) {
            self.details = details
            self.authenticationData = authenticationData
            self.paymentData = paymentData
            self.threeDsAuthenticationOnly = threeDsAuthenticationOnly
        }
    }
}

extension AdyenCheckoutContracts.API.Payments.Details.Request.SubmitHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Payments.Details.Request.SubmitHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
