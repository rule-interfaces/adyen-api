import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Terminal.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Store: Hashable, Sendable, JSON.Coded {
        public var store: String
        public var address: Adyen.Terminal.Management.Address?
        public var description: String?
        @Named("inStoreTerminals")
        public var inStoreTerminals: [String]?
        @Named("merchantAccountCode")
        public var merchantAccountCode: String?
        public var status: String?

        public init(
            store: String,
            address: Adyen.Terminal.Management.Address? = nil,
            description: String? = nil,
            inStoreTerminals: [String]? = nil,
            merchantAccountCode: String? = nil,
            status: String? = nil
        ) {
            self.store = store
            self.address = address
            self.description = description
            self.inStoreTerminals = inStoreTerminals
            self.merchantAccountCode = merchantAccountCode
            self.status = status
        }
    }
}
