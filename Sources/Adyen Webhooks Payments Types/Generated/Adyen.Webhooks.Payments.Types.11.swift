public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationModificationData: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Payments.Amount?
        public var type: String?

        public init(amount: Adyen.Webhooks.Payments.Amount? = nil, type: String? = nil) {
            self.amount = amount
            self.type = type
        }
    }
}
