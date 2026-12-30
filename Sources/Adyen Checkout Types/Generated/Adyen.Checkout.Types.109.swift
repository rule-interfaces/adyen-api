import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpiCollectDetails: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.UpiCollectDetails.TypeValue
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
        @Named("virtualPaymentAddress")
        public var virtualPaymentAddress: String?

        public init(
            billingSequenceNumber: String? = nil,
            checkoutAttemptId: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            shopperNotificationReference: String? = nil,
            storedPaymentMethodId: String? = nil,
            virtualPaymentAddress: String? = nil
        ) {
            self.billingSequenceNumber = billingSequenceNumber
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.shopperNotificationReference = shopperNotificationReference
            self.storedPaymentMethodId = storedPaymentMethodId
            self.virtualPaymentAddress = virtualPaymentAddress
            self.type = .upiCollect
        }

        private init(
            type: Adyen.Checkout.UpiCollectDetails.TypeValue,
            billingSequenceNumber: String?,
            checkoutAttemptId: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            shopperNotificationReference: String?,
            storedPaymentMethodId: String?,
            virtualPaymentAddress: String?
        ) {
            self.type = type
            self.billingSequenceNumber = billingSequenceNumber
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.shopperNotificationReference = shopperNotificationReference
            self.storedPaymentMethodId = storedPaymentMethodId
            self.virtualPaymentAddress = virtualPaymentAddress
        }
    }
}

extension Adyen.Checkout.UpiCollectDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.UpiCollectDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case upiCollect = "upi_collect"
    }
}
