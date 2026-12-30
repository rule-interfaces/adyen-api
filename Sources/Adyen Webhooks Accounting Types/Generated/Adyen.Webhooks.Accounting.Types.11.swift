public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferNotificationTransferTracking: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}
