import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredValueData: Hashable, Sendable, JSON.Coded {
        @Named("StoredValueTransactionType")
        public var storedValueTransactionType: Adyen.Cloud.Device.StoredValueData.StoredValueTransactionType
        @Named("StoredValueProvider")
        public var storedValueProvider: String?
        @Named("StoredValueAccountID")
        public var storedValueAccountId: Adyen.Cloud.Device.StoredValueAccountID?
        @Named("OriginalPOITransaction")
        public var originalPoiTransaction: Adyen.Cloud.Device.OriginalPOITransaction?
        @Named("ProductCode")
        public var productCode: String?
        @Named("EanUpc")
        public var eanUpc: String?
        @Named("ItemAmount")
        public var itemAmount: JSON.Decimal?
        @Named("Currency")
        public var currency: String?

        public init(
            storedValueTransactionType: Adyen.Cloud.Device.StoredValueData.StoredValueTransactionType,
            storedValueProvider: String? = nil,
            storedValueAccountId: Adyen.Cloud.Device.StoredValueAccountID? = nil,
            originalPoiTransaction: Adyen.Cloud.Device.OriginalPOITransaction? = nil,
            productCode: String? = nil,
            eanUpc: String? = nil,
            itemAmount: JSON.Decimal? = nil,
            currency: String? = nil
        ) {
            self.storedValueTransactionType = storedValueTransactionType
            self.storedValueProvider = storedValueProvider
            self.storedValueAccountId = storedValueAccountId
            self.originalPoiTransaction = originalPoiTransaction
            self.productCode = productCode
            self.eanUpc = eanUpc
            self.itemAmount = itemAmount
            self.currency = currency
        }
    }
}

extension Adyen.Cloud.Device.StoredValueData.StoredValueTransactionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Reserve": .reserve
            case "Activate": .activate
            case "Load": .load
            case "Unload": .unload
            case "Reverse": .reverse
            case "Duplicate": .duplicate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reserve: "Reserve"
        case .activate: "Activate"
        case .load: "Load"
        case .unload: "Unload"
        case .reverse: "Reverse"
        case .duplicate: "Duplicate"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.StoredValueData {
    public enum StoredValueTransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reserve
        case activate
        case load
        case unload
        case reverse
        case duplicate
        case other(String)
    }
}
