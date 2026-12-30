import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredValueRequest: Hashable, Sendable, JSON.Coded {
        @Named("SaleData")
        public var saleData: Adyen.Cloud.Device.SaleData
        @Named("StoredValueData")
        public var storedValueData: [Adyen.Cloud.Device.StoredValueData]

        public init(saleData: Adyen.Cloud.Device.SaleData, storedValueData: [Adyen.Cloud.Device.StoredValueData]) {
            self.saleData = saleData
            self.storedValueData = storedValueData
        }
    }
}
