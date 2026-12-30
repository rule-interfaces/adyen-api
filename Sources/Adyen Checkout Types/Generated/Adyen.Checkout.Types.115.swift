import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeChatPayMiniProgramDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.WeChatPayMiniProgramDetails.TypeValue.wechatpayMiniProgram)
        public let type: Adyen.Checkout.WeChatPayMiniProgramDetails.TypeValue
        @Named("appId")
        public var appId: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        public var openid: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            appId: String? = nil,
            checkoutAttemptId: String? = nil,
            openid: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.appId = appId
            self.checkoutAttemptId = checkoutAttemptId
            self.openid = openid
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .wechatpayMiniProgram
        }

        private init(
            type: Adyen.Checkout.WeChatPayMiniProgramDetails.TypeValue,
            appId: String?,
            checkoutAttemptId: String?,
            openid: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?
        ) {
            self.type = type
            self.appId = appId
            self.checkoutAttemptId = checkoutAttemptId
            self.openid = openid
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.WeChatPayMiniProgramDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.WeChatPayMiniProgramDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wechatpayMiniProgram
    }
}
