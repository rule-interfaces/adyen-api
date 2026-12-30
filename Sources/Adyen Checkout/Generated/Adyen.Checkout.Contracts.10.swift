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
    public struct OriginKeys: OriginKeys.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: AdyenCheckoutContracts.API.OriginKeys.Request.CreateHeaders,
                _ request: AdyenCheckoutContracts.API.OriginKeys.Request.Create
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.UtilityResponse
        }
    }
}

extension AdyenCheckoutContracts.API.OriginKeys: HTTP.Interface {}

extension AdyenCheckoutContracts.API.OriginKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/originKeys"
        HTTP.Header.record(AdyenCheckoutContracts.API.OriginKeys.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.OriginKeys.Request.Create.self)
    }
}

extension AdyenCheckoutContracts.API.OriginKeys {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.OriginKeys.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.OriginKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("originDomains")
        public var originDomains: [String]

        public init(originDomains: [String]) {
            self.originDomains = originDomains
        }
    }
}

extension AdyenCheckoutContracts.API.OriginKeys.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.OriginKeys.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
