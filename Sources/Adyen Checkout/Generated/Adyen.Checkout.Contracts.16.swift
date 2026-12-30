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

extension AdyenCheckoutContracts.API.Paypal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateOrder: UpdateOrder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ headers: AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues.CallAsFunctionHeaders,
                _ request: AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues.CallAsFunction
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.PaypalUpdateOrderResponse
        }
    }
}

extension AdyenCheckoutContracts.API.Paypal.UpdateOrder: HTTP.Interface {}

extension AdyenCheckoutContracts.API.Paypal.UpdateOrder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/paypal/updateOrder"
        HTTP.Header.record(AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues.CallAsFunction.self)
    }
}

extension AdyenCheckoutContracts.API.Paypal.UpdateOrder {
    public enum RequestValues {}
}

extension AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount?
        @Named("deliveryAddress")
        public var deliveryAddress: Adyen.Checkout.DeliveryAddress?
        @Named("deliveryMethods")
        public var deliveryMethods: [Adyen.Checkout.DeliveryMethod]?
        @Named("discountAmount")
        public var discountAmount: Adyen.Checkout.Amount?
        @Named("paymentData")
        public var paymentData: String?
        @Named("pspReference")
        public var pspReference: String?
        @Named("sessionId")
        public var sessionId: String?
        @Named("shippingAmount")
        public var shippingAmount: Adyen.Checkout.Amount?
        @Named("taxTotal")
        public var taxTotal: Adyen.Checkout.TaxTotal?

        public init(
            amount: Adyen.Checkout.Amount? = nil,
            deliveryAddress: Adyen.Checkout.DeliveryAddress? = nil,
            deliveryMethods: [Adyen.Checkout.DeliveryMethod]? = nil,
            discountAmount: Adyen.Checkout.Amount? = nil,
            paymentData: String? = nil,
            pspReference: String? = nil,
            sessionId: String? = nil,
            shippingAmount: Adyen.Checkout.Amount? = nil,
            taxTotal: Adyen.Checkout.TaxTotal? = nil
        ) {
            self.amount = amount
            self.deliveryAddress = deliveryAddress
            self.deliveryMethods = deliveryMethods
            self.discountAmount = discountAmount
            self.paymentData = paymentData
            self.pspReference = pspReference
            self.sessionId = sessionId
            self.shippingAmount = shippingAmount
            self.taxTotal = taxTotal
        }
    }
}

extension AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.Paypal.UpdateOrder.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
