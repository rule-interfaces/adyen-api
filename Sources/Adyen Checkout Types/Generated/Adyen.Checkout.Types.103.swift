import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RatepayDetails: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Checkout.RatepayDetails.TypeValue
        @Named("billingAddress")
        public var billingAddress: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("deliveryAddress")
        public var deliveryAddress: String?
        @Named("personalDetails")
        public var personalDetails: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            type: Adyen.Checkout.RatepayDetails.TypeValue,
            billingAddress: String? = nil,
            checkoutAttemptId: String? = nil,
            deliveryAddress: String? = nil,
            personalDetails: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.type = type
            self.billingAddress = billingAddress
            self.checkoutAttemptId = checkoutAttemptId
            self.deliveryAddress = deliveryAddress
            self.personalDetails = personalDetails
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.RatepayDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ratepay": .ratepay
            case "ratepay_directdebit": .ratepayDirectdebit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ratepay: "ratepay"
        case .ratepayDirectdebit: "ratepay_directdebit"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.RatepayDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ratepay
        case ratepayDirectdebit
        case other(String)
    }
}
