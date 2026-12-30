import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayUUpiDetails: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.PayUUpiDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("shopperNotificationReference")
        public var shopperNotificationReference: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        @Named("virtualPaymentAddress")
        public var virtualPaymentAddress: String?

        public init(
            checkoutAttemptId: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            shopperNotificationReference: String? = nil,
            storedPaymentMethodId: String? = nil,
            virtualPaymentAddress: String? = nil
        ) {
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.shopperNotificationReference = shopperNotificationReference
            self.storedPaymentMethodId = storedPaymentMethodId
            self.virtualPaymentAddress = virtualPaymentAddress
            self.type = .payuInUpi
        }

        private init(
            type: Adyen.Checkout.PayUUpiDetails.TypeValue,
            checkoutAttemptId: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            shopperNotificationReference: String?,
            storedPaymentMethodId: String?,
            virtualPaymentAddress: String?
        ) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.shopperNotificationReference = shopperNotificationReference
            self.storedPaymentMethodId = storedPaymentMethodId
            self.virtualPaymentAddress = virtualPaymentAddress
        }
    }
}

extension Adyen.Checkout.PayUUpiDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.PayUUpiDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case payuInUpi = "payu_IN_upi"
    }
}
