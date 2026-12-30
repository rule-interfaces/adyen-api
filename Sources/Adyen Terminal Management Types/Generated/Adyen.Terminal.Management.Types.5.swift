import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Terminal.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTerminalsUnderAccountResponse: Hashable, Sendable, JSON.Coded {
        @Named("companyAccount")
        public var companyAccount: String
        @Named("inventoryTerminals")
        public var inventoryTerminals: [String]?
        @Named("merchantAccounts")
        public var merchantAccounts: [Adyen.Terminal.Management.MerchantAccount]?

        public init(companyAccount: String, inventoryTerminals: [String]? = nil, merchantAccounts: [Adyen.Terminal.Management.MerchantAccount]? = nil) {
            self.companyAccount = companyAccount
            self.inventoryTerminals = inventoryTerminals
            self.merchantAccounts = merchantAccounts
        }
    }
}
