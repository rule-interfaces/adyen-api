import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundFundsTransferNotificationContent: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Platforms.Amount
        @Named("originalReference")
        public var originalReference: String
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        @Named("merchantReference")
        public var merchantReference: String?
        public var status: Adyen.Webhooks.Platforms.OperationStatus?

        public init(
            amount: Adyen.Webhooks.Platforms.Amount,
            originalReference: String,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            merchantReference: String? = nil,
            status: Adyen.Webhooks.Platforms.OperationStatus? = nil
        ) {
            self.amount = amount
            self.originalReference = originalReference
            self.invalidFields = invalidFields
            self.merchantReference = merchantReference
            self.status = status
        }
    }
}
