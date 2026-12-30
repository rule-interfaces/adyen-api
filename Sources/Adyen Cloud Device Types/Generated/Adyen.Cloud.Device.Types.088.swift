import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredValueResult: Hashable, Sendable, JSON.Coded {
        @Named("StoredValueTransactionType")
        public var storedValueTransactionType: Adyen.Cloud.Device.StoredValueResult.StoredValueTransactionType
        @Named("ProductCode")
        public var productCode: String?
        @Named("EanUpc")
        public var eanUpc: String?
        @Named("ItemAmount")
        public var itemAmount: JSON.Decimal?
        @Named("Currency")
        public var currency: String?
        @Named("StoredValueAccountStatus")
        public var storedValueAccountStatus: Adyen.Cloud.Device.StoredValueAccountStatus?
        @Named("HostTransactionID")
        public var hostTransactionId: Adyen.Cloud.Device.TransactionIDType?

        public init(
            storedValueTransactionType: Adyen.Cloud.Device.StoredValueResult.StoredValueTransactionType,
            productCode: String? = nil,
            eanUpc: String? = nil,
            itemAmount: JSON.Decimal? = nil,
            currency: String? = nil,
            storedValueAccountStatus: Adyen.Cloud.Device.StoredValueAccountStatus? = nil,
            hostTransactionId: Adyen.Cloud.Device.TransactionIDType? = nil
        ) {
            self.storedValueTransactionType = storedValueTransactionType
            self.productCode = productCode
            self.eanUpc = eanUpc
            self.itemAmount = itemAmount
            self.currency = currency
            self.storedValueAccountStatus = storedValueAccountStatus
            self.hostTransactionId = hostTransactionId
        }
    }
}

extension Adyen.Cloud.Device.StoredValueResult.StoredValueTransactionType {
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

extension Adyen.Cloud.Device.StoredValueResult {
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
