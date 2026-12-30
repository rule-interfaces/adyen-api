import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AfterpayDetails: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Checkout.AfterpayDetails.TypeValue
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
            type: Adyen.Checkout.AfterpayDetails.TypeValue,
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

extension Adyen.Checkout.AfterpayDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "afterpay_default": .afterpayDefault
            case "afterpaytouch": .afterpaytouch
            case "afterpaytouch_US": .afterpaytouchUs
            case "afterpay_b2b": .afterpayB2b
            case "clearpay": .clearpay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .afterpayDefault: "afterpay_default"
        case .afterpaytouch: "afterpaytouch"
        case .afterpaytouchUs: "afterpaytouch_US"
        case .afterpayB2b: "afterpay_b2b"
        case .clearpay: "clearpay"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AfterpayDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case afterpayDefault
        case afterpaytouch
        case afterpaytouchUs
        case afterpayB2b
        case clearpay
        case other(String)
    }
}
