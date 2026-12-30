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
    public struct CardDetails: CardDetails.Interface, Sendable {
        public protocol Interface {
            func get(
                _ headers: AdyenCheckoutContracts.API.CardDetails.Request.GetHeaders,
                _ request: AdyenCheckoutContracts.API.CardDetails.Request.Get
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CardDetailsResponse
        }
    }
}

extension AdyenCheckoutContracts.API.CardDetails: HTTP.Interface {}

extension AdyenCheckoutContracts.API.CardDetails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/cardDetails"
        HTTP.Header.record(AdyenCheckoutContracts.API.CardDetails.Request.GetHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.CardDetails.Request.Get.self)
    }
}

extension AdyenCheckoutContracts.API.CardDetails {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.CardDetails.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.CardDetails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("cardNumber")
        public var cardNumber: String?
        @Named("countryCode")
        public var countryCode: String?
        @Named("encryptedCardNumber")
        public var encryptedCardNumber: String?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        @Named("supportedBrands")
        public var supportedBrands: [String]?

        public init(
            merchantAccount: String,
            cardNumber: String? = nil,
            countryCode: String? = nil,
            encryptedCardNumber: String? = nil,
            shopperReference: String? = nil,
            storedPaymentMethodId: String? = nil,
            supportedBrands: [String]? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.cardNumber = cardNumber
            self.countryCode = countryCode
            self.encryptedCardNumber = encryptedCardNumber
            self.shopperReference = shopperReference
            self.storedPaymentMethodId = storedPaymentMethodId
            self.supportedBrands = supportedBrands
        }
    }
}

extension AdyenCheckoutContracts.API.CardDetails.Request.GetHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.CardDetails.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.CardDetails.Request.Get: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "merchantAccount": merchantAccount as Any,
                "cardNumber": cardNumber.map { _ in "hidden" } as Any,
                "countryCode": countryCode as Any,
                "encryptedCardNumber": encryptedCardNumber.map { _ in "hidden" } as Any,
                "shopperReference": shopperReference as Any,
                "storedPaymentMethodId": storedPaymentMethodId as Any,
                "supportedBrands": supportedBrands as Any,
            ],
            displayStyle: .struct
        )
    }
}
