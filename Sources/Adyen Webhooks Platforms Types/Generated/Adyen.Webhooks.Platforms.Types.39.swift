import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledRefundsNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        @Named("lastPayout")
        public var lastPayout: Adyen.Webhooks.Platforms.Transaction?
        @Named("refundResults")
        public var refundResults: [Adyen.Webhooks.Platforms.RefundResult]?

        @inline(never)
        public init(
            accountCode: String? = nil,
            accountHolderCode: String? = nil,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            lastPayout: Adyen.Webhooks.Platforms.Transaction? = nil,
            refundResults: [Adyen.Webhooks.Platforms.RefundResult]? = nil
        ) {
            self.accountCode = accountCode
            self.accountHolderCode = accountHolderCode
            self.invalidFields = invalidFields
            self.lastPayout = lastPayout
            self.refundResults = refundResults
        }
    }
}
