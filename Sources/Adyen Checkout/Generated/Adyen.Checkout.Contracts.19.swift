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
    public struct StoredPaymentMethods: StoredPaymentMethods.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AdyenCheckoutContracts.API.StoredPaymentMethods.Request.ListQuery) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.ListStoredPaymentMethodsResponse
            func create(
                _ headers: AdyenCheckoutContracts.API.StoredPaymentMethods.Request.CreateHeaders,
                _ request: AdyenCheckoutContracts.API.StoredPaymentMethods.Request.Create
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.StoredPaymentMethodResource
            func delete(storedPaymentMethodId: String, _ query: AdyenCheckoutContracts.API.StoredPaymentMethods.Request.DeleteQuery) async throws(Adyen.Checkout.Failure)
        }
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods: HTTP.Interface {}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v72/storedPaymentMethods"
        HTTP.Query.form(AdyenCheckoutContracts.API.StoredPaymentMethods.Request.ListQuery.self)
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/storedPaymentMethods"
        HTTP.Header.record(AdyenCheckoutContracts.API.StoredPaymentMethods.Request.CreateHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.StoredPaymentMethods.Request.Create.self)
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v72/storedPaymentMethods"
        \.storedPaymentMethodId
        HTTP.Query.form(AdyenCheckoutContracts.API.StoredPaymentMethods.Request.DeleteQuery.self)
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("shopperReference")
        public var shopperReference: String?
        @Named("merchantAccount")
        public var merchantAccount: String?

        public init(shopperReference: String? = nil, merchantAccount: String? = nil) {
            self.shopperReference = shopperReference
            self.merchantAccount = merchantAccount
        }
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("paymentMethod")
        public var paymentMethod: Adyen.Checkout.PaymentMethodToStore
        @Named("recurringProcessingModel")
        public var recurringProcessingModel: AdyenCheckoutContracts.API.StoredPaymentMethods.Request.Create.RecurringProcessingModel
        @Named("shopperReference")
        public var shopperReference: String
        public var opi: Adyen.Checkout.OpiRequest?
        @Named("shopperEmail")
        public var shopperEmail: String?
        @Named("shopperIP")
        public var shopperIp: String?

        public init(
            merchantAccount: String,
            paymentMethod: Adyen.Checkout.PaymentMethodToStore,
            recurringProcessingModel: AdyenCheckoutContracts.API.StoredPaymentMethods.Request.Create.RecurringProcessingModel,
            shopperReference: String,
            opi: Adyen.Checkout.OpiRequest? = nil,
            shopperEmail: String? = nil,
            shopperIp: String? = nil
        ) {
            self.merchantAccount = merchantAccount
            self.paymentMethod = paymentMethod
            self.recurringProcessingModel = recurringProcessingModel
            self.shopperReference = shopperReference
            self.opi = opi
            self.shopperEmail = shopperEmail
            self.shopperIp = shopperIp
        }
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("shopperReference")
        public var shopperReference: String
        @Named("merchantAccount")
        public var merchantAccount: String

        public init(shopperReference: String, merchantAccount: String) {
            self.shopperReference = shopperReference
            self.merchantAccount = merchantAccount
        }
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Request.Create.RecurringProcessingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CardOnFile": .cardOnFile
            case "Subscription": .subscription
            case "UnscheduledCardOnFile": .unscheduledCardOnFile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardOnFile: "CardOnFile"
        case .subscription: "Subscription"
        case .unscheduledCardOnFile: "UnscheduledCardOnFile"
        case .other(let value): value
        }
    }
}

extension AdyenCheckoutContracts.API.StoredPaymentMethods.Request.Create {
    public enum RecurringProcessingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardOnFile
        case subscription
        case unscheduledCardOnFile
        case other(String)
    }
}
