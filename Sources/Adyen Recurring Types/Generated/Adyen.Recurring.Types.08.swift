import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotifyShopperResult: Hashable, Sendable, JSON.Coded {
        @Named("displayedReference")
        public var displayedReference: String?
        public var message: String?
        @Named("pspReference")
        public var pspReference: String?
        public var reference: String?
        @Named("resultCode")
        public var resultCode: String?
        @Named("shopperNotificationReference")
        public var shopperNotificationReference: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            displayedReference: String? = nil,
            message: String? = nil,
            pspReference: String? = nil,
            reference: String? = nil,
            resultCode: String? = nil,
            shopperNotificationReference: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.displayedReference = displayedReference
            self.message = message
            self.pspReference = pspReference
            self.reference = reference
            self.resultCode = resultCode
            self.shopperNotificationReference = shopperNotificationReference
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}
