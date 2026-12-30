import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderStatusChangeNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        @Named("newStatus")
        public var newStatus: Adyen.Webhooks.Platforms.AccountHolderStatus?
        @Named("oldStatus")
        public var oldStatus: Adyen.Webhooks.Platforms.AccountHolderStatus?
        public var reason: String?

        public init(
            accountHolderCode: String,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            newStatus: Adyen.Webhooks.Platforms.AccountHolderStatus? = nil,
            oldStatus: Adyen.Webhooks.Platforms.AccountHolderStatus? = nil,
            reason: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.invalidFields = invalidFields
            self.newStatus = newStatus
            self.oldStatus = oldStatus
            self.reason = reason
        }
    }
}
