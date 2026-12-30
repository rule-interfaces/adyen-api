public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompensateNegativeBalanceNotificationContent: Hashable, Sendable, JSON.Coded {
        public var records: [Adyen.Webhooks.Platforms.CompensateNegativeBalanceNotificationRecord]?

        public init(records: [Adyen.Webhooks.Platforms.CompensateNegativeBalanceNotificationRecord]? = nil) {
            self.records = records
        }
    }
}
