import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFailureNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("errorFields")
        public var errorFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        @Named("errorMessage")
        public var errorMessage: Adyen.Webhooks.Platforms.Message?
        @Named("modificationMerchantReference")
        public var modificationMerchantReference: String?
        @Named("modificationPspReference")
        public var modificationPspReference: String?
        @Named("paymentMerchantReference")
        public var paymentMerchantReference: String?
        @Named("paymentPspReference")
        public var paymentPspReference: String?

        public init(
            errorFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            errorMessage: Adyen.Webhooks.Platforms.Message? = nil,
            modificationMerchantReference: String? = nil,
            modificationPspReference: String? = nil,
            paymentMerchantReference: String? = nil,
            paymentPspReference: String? = nil
        ) {
            self.errorFields = errorFields
            self.errorMessage = errorMessage
            self.modificationMerchantReference = modificationMerchantReference
            self.modificationPspReference = modificationPspReference
            self.paymentMerchantReference = paymentMerchantReference
            self.paymentPspReference = paymentPspReference
        }
    }
}
