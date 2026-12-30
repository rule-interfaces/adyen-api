import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MobilePayDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.MobilePayDetails.TypeValue.mobilepay)
        public let type: Adyen.Checkout.MobilePayDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(checkoutAttemptId: String? = nil, sdkData: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
            self.type = .mobilepay
        }

        private init(type: Adyen.Checkout.MobilePayDetails.TypeValue, checkoutAttemptId: String?, sdkData: String?) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.MobilePayDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.MobilePayDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobilepay
    }
}
