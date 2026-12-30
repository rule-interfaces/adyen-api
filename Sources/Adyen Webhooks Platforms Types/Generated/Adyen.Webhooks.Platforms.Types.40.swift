import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferFundsNotificationContent: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Platforms.Amount?
        @Named("destinationAccountCode")
        public var destinationAccountCode: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("sourceAccountCode")
        public var sourceAccountCode: String?
        public var status: Adyen.Webhooks.Platforms.OperationStatus?
        @Named("transferCode")
        public var transferCode: String?

        public init(
            amount: Adyen.Webhooks.Platforms.Amount? = nil,
            destinationAccountCode: String? = nil,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            merchantReference: String? = nil,
            sourceAccountCode: String? = nil,
            status: Adyen.Webhooks.Platforms.OperationStatus? = nil,
            transferCode: String? = nil
        ) {
            self.amount = amount
            self.destinationAccountCode = destinationAccountCode
            self.invalidFields = invalidFields
            self.merchantReference = merchantReference
            self.sourceAccountCode = sourceAccountCode
            self.status = status
            self.transferCode = transferCode
        }
    }
}
