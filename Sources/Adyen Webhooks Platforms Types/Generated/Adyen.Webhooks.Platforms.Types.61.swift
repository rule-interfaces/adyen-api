import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutMethod: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("recurringDetailReference")
        public var recurringDetailReference: String
        @Named("shopperReference")
        public var shopperReference: String
        @Named("payoutMethodCode")
        public var payoutMethodCode: String?
        @Named("payoutMethodReference")
        public var payoutMethodReference: String?

        public init(merchantAccount: String, recurringDetailReference: String, shopperReference: String, payoutMethodCode: String? = nil, payoutMethodReference: String? = nil) {
            self.merchantAccount = merchantAccount
            self.recurringDetailReference = recurringDetailReference
            self.shopperReference = shopperReference
            self.payoutMethodCode = payoutMethodCode
            self.payoutMethodReference = payoutMethodReference
        }
    }
}
