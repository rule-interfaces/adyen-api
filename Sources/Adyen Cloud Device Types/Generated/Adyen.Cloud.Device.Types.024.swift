import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReversalRequest: Hashable, Sendable, JSON.Coded {
        @Named("OriginalPOITransaction")
        public var originalPoiTransaction: Adyen.Cloud.Device.OriginalPOITransaction
        @Named("ReversalReason")
        public var reversalReason: Adyen.Cloud.Device.ReversalRequest.ReversalReason
        @Named("SaleData")
        public var saleData: Adyen.Cloud.Device.SaleData?
        @Named("ReversedAmount")
        public var reversedAmount: JSON.Decimal?

        public init(
            originalPoiTransaction: Adyen.Cloud.Device.OriginalPOITransaction,
            reversalReason: Adyen.Cloud.Device.ReversalRequest.ReversalReason,
            saleData: Adyen.Cloud.Device.SaleData? = nil,
            reversedAmount: JSON.Decimal? = nil
        ) {
            self.originalPoiTransaction = originalPoiTransaction
            self.reversalReason = reversalReason
            self.saleData = saleData
            self.reversedAmount = reversedAmount
        }
    }
}

extension Adyen.Cloud.Device.ReversalRequest.ReversalReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CustCancel": .custCancel
            case "MerchantCancel": .merchantCancel
            case "Malfunction": .malfunction
            case "Unable2Compl": .unable2Compl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custCancel: "CustCancel"
        case .merchantCancel: "MerchantCancel"
        case .malfunction: "Malfunction"
        case .unable2Compl: "Unable2Compl"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.ReversalRequest {
    public enum ReversalReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custCancel
        case merchantCancel
        case malfunction
        case unable2Compl
        case other(String)
    }
}
