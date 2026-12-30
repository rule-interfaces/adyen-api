import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefundResult: Hashable, Sendable, JSON.Coded {
        @Named("originalTransaction")
        public var originalTransaction: Adyen.Webhooks.Platforms.Transaction?
        @Named("pspReference")
        public var pspReference: String?
        public var response: String?

        @inline(never)
        public init(originalTransaction: Adyen.Webhooks.Platforms.Transaction? = nil, pspReference: String? = nil, response: String? = nil) {
            self.originalTransaction = originalTransaction
            self.pspReference = pspReference
            self.response = response
        }
    }
}
