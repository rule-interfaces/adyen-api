import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigratedStores: Hashable, Sendable, JSON.Coded {
        @Named("businessLineId")
        public var businessLineId: String?
        @Named("storeCode")
        public var storeCode: String?
        @Named("storeId")
        public var storeId: String?
        @Named("storeReference")
        public var storeReference: String?

        public init(businessLineId: String? = nil, storeCode: String? = nil, storeId: String? = nil, storeReference: String? = nil) {
            self.businessLineId = businessLineId
            self.storeCode = storeCode
            self.storeId = storeId
            self.storeReference = storeReference
        }
    }
}
