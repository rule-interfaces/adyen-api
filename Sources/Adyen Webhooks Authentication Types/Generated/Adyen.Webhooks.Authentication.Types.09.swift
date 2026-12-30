import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseInfo: Hashable, Sendable, JSON.Coded {
        public var date: String
        @Named("merchantName")
        public var merchantName: String
        @Named("originalAmount")
        public var originalAmount: Adyen.Webhooks.Authentication.Amount

        public init(date: String, merchantName: String, originalAmount: Adyen.Webhooks.Authentication.Amount) {
            self.date = date
            self.merchantName = merchantName
            self.originalAmount = originalAmount
        }
    }
}
