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

extension AdyenCheckoutContracts.API.ApplePay {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AdyenCheckoutContracts.API.ApplePay.Sessions.Request.CreateHeaders,
                _ request: AdyenCheckoutContracts.API.ApplePay.Sessions.Request.Create
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.ApplePaySessionResponse
        }
    }
}

extension AdyenCheckoutContracts.API.ApplePay.Sessions: HTTP.Interface {}

extension AdyenCheckoutContracts.API.ApplePay.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/applePay/sessions"
        HTTP.Header.record(AdyenCheckoutContracts.API.ApplePay.Sessions.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.ApplePay.Sessions.Request.Create.self)
    }
}

extension AdyenCheckoutContracts.API.ApplePay.Sessions {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.ApplePay.Sessions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.ApplePay.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        @Named("domainName")
        public var domainName: String
        @Named("merchantIdentifier")
        public var merchantIdentifier: String
        @Named("validationURL")
        public var validationUrl: String?

        public init(displayName: String, domainName: String, merchantIdentifier: String, validationUrl: String? = nil) {
            self.displayName = displayName
            self.domainName = domainName
            self.merchantIdentifier = merchantIdentifier
            self.validationUrl = validationUrl
        }
    }
}

extension AdyenCheckoutContracts.API.ApplePay.Sessions.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.ApplePay.Sessions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
