import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Devices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAssignment: Hashable, Sendable, JSON.Coded {
        @Named("companyId")
        public var companyId: String?
        @Named("merchantId")
        public var merchantId: String?
        public var status: String?
        @Named("storeId")
        public var storeId: String?

        public init(companyId: String? = nil, merchantId: String? = nil, status: String? = nil, storeId: String? = nil) {
            self.companyId = companyId
            self.merchantId = merchantId
            self.status = status
            self.storeId = storeId
        }
    }
}
