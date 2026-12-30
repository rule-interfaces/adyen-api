import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MbwayDetails: Hashable, Sendable, JSON.Coded {
        @Named("shopperEmail")
        public var shopperEmail: String
        @Named("telephoneNumber")
        public var telephoneNumber: String
        @Absent(Adyen.Checkout.MbwayDetails.TypeValue.mbway)
        public let type: Adyen.Checkout.MbwayDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(shopperEmail: String, telephoneNumber: String, checkoutAttemptId: String? = nil, sdkData: String? = nil) {
            self.shopperEmail = shopperEmail
            self.telephoneNumber = telephoneNumber
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
            self.type = .mbway
        }

        private init(shopperEmail: String, telephoneNumber: String, type: Adyen.Checkout.MbwayDetails.TypeValue, checkoutAttemptId: String?, sdkData: String?) {
            self.shopperEmail = shopperEmail
            self.telephoneNumber = telephoneNumber
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.MbwayDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.MbwayDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mbway
    }
}
