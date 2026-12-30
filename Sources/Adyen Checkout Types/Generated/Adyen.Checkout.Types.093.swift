import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPalDetails: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.PayPalDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("orderID")
        public var orderId: String?
        @Named("payeePreferred")
        public var payeePreferred: String?
        @Named("payerID")
        public var payerId: String?
        @Named("payerSelected")
        public var payerSelected: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var subtype: Adyen.Checkout.PayPalDetails.Subtype?

        public init(
            checkoutAttemptId: String? = nil,
            orderId: String? = nil,
            payeePreferred: String? = nil,
            payerId: String? = nil,
            payerSelected: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            subtype: Adyen.Checkout.PayPalDetails.Subtype? = nil
        ) {
            self.checkoutAttemptId = checkoutAttemptId
            self.orderId = orderId
            self.payeePreferred = payeePreferred
            self.payerId = payerId
            self.payerSelected = payerSelected
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
            self.type = .paypal
        }

        private init(
            type: Adyen.Checkout.PayPalDetails.TypeValue,
            checkoutAttemptId: String?,
            orderId: String?,
            payeePreferred: String?,
            payerId: String?,
            payerSelected: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?,
            subtype: Adyen.Checkout.PayPalDetails.Subtype?
        ) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.orderId = orderId
            self.payeePreferred = payeePreferred
            self.payerId = payerId
            self.payerSelected = payerSelected
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
        }
    }
}

extension Adyen.Checkout.PayPalDetails.Subtype {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "express": .express
            case "redirect": .redirect
            case "sdk": .sdk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .express: "express"
        case .redirect: "redirect"
        case .sdk: "sdk"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PayPalDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.PayPalDetails {
    public enum Subtype: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case express
        case redirect
        case sdk
        case other(String)
    }
}

extension Adyen.Checkout.PayPalDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paypal
    }
}
