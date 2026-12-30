import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutSDKAction: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Checkout.CheckoutSDKAction.TypeValue
        @Named("paymentData")
        public var paymentData: String?
        @Named("paymentMethodType")
        public var paymentMethodType: String?
        @Named("sdkData")
        public var sdkData: [String: String]?
        public var url: String?

        public init(type: Adyen.Checkout.CheckoutSDKAction.TypeValue, paymentData: String? = nil, paymentMethodType: String? = nil, sdkData: [String: String]? = nil, url: String? = nil) {
            self.type = type
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.sdkData = sdkData
            self.url = url
        }
    }
}

extension Adyen.Checkout.CheckoutSDKAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sdk": .sdk
            case "wechatpaySDK": .wechatpaySdk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sdk: "sdk"
        case .wechatpaySdk: "wechatpaySDK"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.CheckoutSDKAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sdk
        case wechatpaySdk
        case other(String)
    }
}
