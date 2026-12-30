import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Tokenization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecurringTokenStoreOperation: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        public var operation: String
        @Named("shopperReference")
        public var shopperReference: String
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String
        public var type: String

        public init(merchantAccount: String, operation: String, shopperReference: String, storedPaymentMethodId: String, type: String) {
            self.merchantAccount = merchantAccount
            self.operation = operation
            self.shopperReference = shopperReference
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = type
        }
    }
}
