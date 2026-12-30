import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Terminal.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantAccount: Hashable, Sendable, JSON.Coded {
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("inStoreTerminals")
        public var inStoreTerminals: [String]?
        @Named("inventoryTerminals")
        public var inventoryTerminals: [String]?
        public var stores: [Adyen.Terminal.Management.Store]?

        public init(merchantAccount: String, inStoreTerminals: [String]? = nil, inventoryTerminals: [String]? = nil, stores: [Adyen.Terminal.Management.Store]? = nil) {
            self.merchantAccount = merchantAccount
            self.inStoreTerminals = inStoreTerminals
            self.inventoryTerminals = inventoryTerminals
            self.stores = stores
        }
    }
}
