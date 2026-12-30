public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantPurchaseData: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Transfers.MerchantPurchaseData.TypeValue
        public var airline: Adyen.Transfers.Airline?
        public var lodging: [Adyen.Transfers.Lodging]?

        public init(airline: Adyen.Transfers.Airline? = nil, lodging: [Adyen.Transfers.Lodging]? = nil) {
            self.airline = airline
            self.lodging = lodging
            self.type = .merchantPurchaseData
        }

        private init(type: Adyen.Transfers.MerchantPurchaseData.TypeValue, airline: Adyen.Transfers.Airline?, lodging: [Adyen.Transfers.Lodging]?) {
            self.type = type
            self.airline = airline
            self.lodging = lodging
        }
    }
}

extension Adyen.Transfers.MerchantPurchaseData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.MerchantPurchaseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case merchantPurchaseData
    }
}
