import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSecure: Hashable, Sendable, JSON.Coded {
        @Named("acsTransactionId")
        public var acsTransactionId: String?

        public init(acsTransactionId: String? = nil) {
            self.acsTransactionId = acsTransactionId
        }
    }
}
