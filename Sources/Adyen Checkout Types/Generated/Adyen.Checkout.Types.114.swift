import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeChatPayDetails: Hashable, Sendable, JSON.Coded {
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var type: Adyen.Checkout.WeChatPayDetails.TypeValue?

        public init(
            checkoutAttemptId: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            type: Adyen.Checkout.WeChatPayDetails.TypeValue? = nil
        ) {
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = type
        }
    }
}

extension Adyen.Checkout.WeChatPayDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wechatpay": .wechatpay
            case "wechatpay_pos": .wechatpayPos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wechatpay: "wechatpay"
        case .wechatpayPos: "wechatpay_pos"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.WeChatPayDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wechatpay
        case wechatpayPos
        case other(String)
    }
}
