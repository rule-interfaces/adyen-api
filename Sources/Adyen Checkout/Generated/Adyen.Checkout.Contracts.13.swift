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
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            var balance: AdyenCheckoutContracts.API.PaymentMethods.Balance { get }
            func list(
                _ headers: AdyenCheckoutContracts.API.PaymentMethods.Request.ListHeaders,
                _ request: AdyenCheckoutContracts.API.PaymentMethods.Request.List
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaymentMethodsResponse
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods: HTTP.Interface {}

extension AdyenCheckoutContracts.API.PaymentMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/paymentMethods"
        HTTP.Header.record(AdyenCheckoutContracts.API.PaymentMethods.Request.ListHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.PaymentMethods.Request.List.self)
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.PaymentMethods.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("allowedPaymentMethods")
        public var allowedPaymentMethods: [String]?
        public var amount: Adyen.Checkout.Amount?
        @Named("blockedPaymentMethods")
        public var blockedPaymentMethods: [String]?
        @Named("browserInfo")
        public var browserInfo: Adyen.Checkout.BrowserInfo?
        public var channel: AdyenCheckoutContracts.API.PaymentMethods.Request.List.Channel?
        @Named("countryCode")
        public var countryCode: String?
        public var order: Adyen.Checkout.EncryptedOrderData?
        @Named("shopperConversionId")
        public var shopperConversionId: String?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperIP")
        public var shopperIp: String?
        @Named("shopperLocale")
        public var shopperLocale: String?
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("splitCardFundingSources")
        public var splitCardFundingSources: Bool?
        public var store: String?
        @Named("storeFiltrationMode")
        public var storeFiltrationMode: AdyenCheckoutContracts.API.PaymentMethods.Request.List.StoreFiltrationMode?
        @Named("telephoneNumber")
        public var telephoneNumber: String?

        public init(
            merchantAccount: String,
            additionalData: [String: String]? = nil,
            allowedPaymentMethods: [String]? = nil,
            amount: Adyen.Checkout.Amount? = nil,
            blockedPaymentMethods: [String]? = nil,
            browserInfo: Adyen.Checkout.BrowserInfo? = nil,
            channel: AdyenCheckoutContracts.API.PaymentMethods.Request.List.Channel? = nil,
            countryCode: String? = nil,
            order: Adyen.Checkout.EncryptedOrderData? = nil,
            shopperConversionId: String? = nil,
            shopperEmail: String? = nil,
            shopperIp: String? = nil,
            shopperLocale: String? = nil,
            shopperReference: String? = nil,
            splitCardFundingSources: Bool? = nil,
            store: String? = nil,
            storeFiltrationMode: AdyenCheckoutContracts.API.PaymentMethods.Request.List.StoreFiltrationMode? = nil,
            telephoneNumber: String? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.additionalData = additionalData
            self.allowedPaymentMethods = allowedPaymentMethods
            self.amount = amount
            self.blockedPaymentMethods = blockedPaymentMethods
            self.browserInfo = browserInfo
            self.channel = channel
            self.countryCode = countryCode
            self.order = order
            self.shopperConversionId = shopperConversionId
            self.shopperEmail = shopperEmail
            self.shopperIp = shopperIp
            self.shopperLocale = shopperLocale
            self.shopperReference = shopperReference
            self.splitCardFundingSources = splitCardFundingSources
            self.store = store
            self.storeFiltrationMode = storeFiltrationMode
            self.telephoneNumber = telephoneNumber
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Request.ListHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Request.List.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iOS": .iOs
            case "Android": .android
            case "Web": .web
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iOs: "iOS"
        case .android: "Android"
        case .web: "Web"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Request.List.StoreFiltrationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exclusive": .exclusive
            case "inclusive": .inclusive
            case "skipFilter": .skipFilter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exclusive: "exclusive"
        case .inclusive: "inclusive"
        case .skipFilter: "skipFilter"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Request.List {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iOs
        case android
        case web
        case other(String)
    }
}

extension AdyenCheckoutContracts.API.PaymentMethods.Request.List {
    public enum StoreFiltrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exclusive
        case inclusive
        case skipFilter
        case other(String)
    }
}
