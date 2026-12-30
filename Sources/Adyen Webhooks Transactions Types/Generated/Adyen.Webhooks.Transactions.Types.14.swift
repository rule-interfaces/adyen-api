public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferNotificationValidationFact: Hashable, Sendable, JSON.Coded {
        public var result: String?
        public var type: String?

        public init(result: String? = nil, type: String? = nil) {
            self.result = result
            self.type = type
        }
    }
}
