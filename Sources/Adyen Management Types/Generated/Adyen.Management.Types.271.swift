import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalReassignmentTarget: Hashable, Sendable, JSON.Coded {
        public var inventory: Bool
        @Named("companyId")
        public var companyId: String?
        @Named("merchantId")
        public var merchantId: String?
        @Named("storeId")
        public var storeId: String?

        public init(inventory: Bool, companyId: String? = nil, merchantId: String? = nil, storeId: String? = nil) {
            self.inventory = inventory
            self.companyId = companyId
            self.merchantId = merchantId
            self.storeId = storeId
        }
    }
}
