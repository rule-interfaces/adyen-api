import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectDebitInitiatedNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String
        public var amount: Adyen.Webhooks.Platforms.Amount
        @Named("merchantAccountCode")
        public var merchantAccountCode: String
        @Named("debitInitiationDate")
        public var debitInitiationDate: Adyen.Webhooks.Platforms.LocalDate?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        public var splits: [Adyen.Webhooks.Platforms.Split]?
        public var status: Adyen.Webhooks.Platforms.OperationStatus?

        public init(
            accountCode: String,
            amount: Adyen.Webhooks.Platforms.Amount,
            merchantAccountCode: String,
            debitInitiationDate: Adyen.Webhooks.Platforms.LocalDate? = nil,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            splits: [Adyen.Webhooks.Platforms.Split]? = nil,
            status: Adyen.Webhooks.Platforms.OperationStatus? = nil
        ) {
            self.accountCode = accountCode
            self.amount = amount
            self.merchantAccountCode = merchantAccountCode
            self.debitInitiationDate = debitInitiationDate
            self.invalidFields = invalidFields
            self.splits = splits
            self.status = status
        }
    }
}
