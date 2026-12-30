public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionNotificationRequestV4: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Transactions.Transaction
        public var environment: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?

        public init(data: Adyen.Webhooks.Transactions.Transaction, environment: String, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, type: String? = nil) {
            self.data = data
            self.environment = environment
            self.timestamp = timestamp
            self.type = type
        }
    }
}
