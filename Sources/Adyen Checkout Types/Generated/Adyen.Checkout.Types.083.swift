import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KlarnaDetails: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Checkout.KlarnaDetails.TypeValue
        @Named("billingAddress")
        public var billingAddress: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("deliveryAddress")
        public var deliveryAddress: String?
        @Named("merchantData")
        public var merchantData: String?
        @Named("personalDetails")
        public var personalDetails: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var subtype: String?

        public init(
            type: Adyen.Checkout.KlarnaDetails.TypeValue,
            billingAddress: String? = nil,
            checkoutAttemptId: String? = nil,
            deliveryAddress: String? = nil,
            merchantData: String? = nil,
            personalDetails: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            subtype: String? = nil
        ) {
            self.type = type
            self.billingAddress = billingAddress
            self.checkoutAttemptId = checkoutAttemptId
            self.deliveryAddress = deliveryAddress
            self.merchantData = merchantData
            self.personalDetails = personalDetails
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
        }
    }
}

extension Adyen.Checkout.KlarnaDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "klarna": .klarna
            case "klarnapayments": .klarnapayments
            case "klarnapayments_account": .klarnapaymentsAccount
            case "klarnapayments_b2b": .klarnapaymentsB2b
            case "klarna_paynow": .klarnaPaynow
            case "klarna_account": .klarnaAccount
            case "klarna_b2b": .klarnaB2b
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .klarna: "klarna"
        case .klarnapayments: "klarnapayments"
        case .klarnapaymentsAccount: "klarnapayments_account"
        case .klarnapaymentsB2b: "klarnapayments_b2b"
        case .klarnaPaynow: "klarna_paynow"
        case .klarnaAccount: "klarna_account"
        case .klarnaB2b: "klarna_b2b"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.KlarnaDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case klarna
        case klarnapayments
        case klarnapaymentsAccount
        case klarnapaymentsB2b
        case klarnaPaynow
        case klarnaAccount
        case klarnaB2b
        case other(String)
    }
}
