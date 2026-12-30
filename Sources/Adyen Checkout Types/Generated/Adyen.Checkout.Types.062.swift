import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidPayDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.AndroidPayDetails.TypeValue.androidpay)
        public let type: Adyen.Checkout.AndroidPayDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(checkoutAttemptId: String? = nil, sdkData: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
            self.type = .androidpay
        }

        private init(type: Adyen.Checkout.AndroidPayDetails.TypeValue, checkoutAttemptId: String?, sdkData: String?) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.AndroidPayDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.AndroidPayDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case androidpay
    }
}
