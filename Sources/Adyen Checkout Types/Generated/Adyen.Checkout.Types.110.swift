import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpiIntentDetails: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.UpiIntentDetails.TypeValue
        @Named("appId")
        public var appId: String?
        @Named("billingSequenceNumber")
        public var billingSequenceNumber: String?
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

        public init(
            appId: String? = nil,
            billingSequenceNumber: String? = nil,
            checkoutAttemptId: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            shopperNotificationReference: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.appId = appId
            self.billingSequenceNumber = billingSequenceNumber
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.shopperNotificationReference = shopperNotificationReference
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .upiIntent
        }

        private init(
            type: Adyen.Checkout.UpiIntentDetails.TypeValue,
            appId: String?,
            billingSequenceNumber: String?,
            checkoutAttemptId: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            shopperNotificationReference: String?,
            storedPaymentMethodId: String?
        ) {
            self.type = type
            self.appId = appId
            self.billingSequenceNumber = billingSequenceNumber
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.shopperNotificationReference = shopperNotificationReference
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.UpiIntentDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.UpiIntentDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case upiIntent = "upi_intent"
    }
}
