public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantPurchaseData: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Webhooks.Transfers.MerchantPurchaseData.TypeValue
        public var airline: Adyen.Webhooks.Transfers.Airline?
        public var lodging: [Adyen.Webhooks.Transfers.Lodging]?

        public init(airline: Adyen.Webhooks.Transfers.Airline? = nil, lodging: [Adyen.Webhooks.Transfers.Lodging]? = nil) {
            self.airline = airline
            self.lodging = lodging
            self.type = .merchantPurchaseData
        }

        private init(type: Adyen.Webhooks.Transfers.MerchantPurchaseData.TypeValue, airline: Adyen.Webhooks.Transfers.Airline?, lodging: [Adyen.Webhooks.Transfers.Lodging]?) {
            self.type = type
            self.airline = airline
            self.lodging = lodging
        }
    }
}

extension Adyen.Webhooks.Transfers.MerchantPurchaseData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transfers.MerchantPurchaseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case merchantPurchaseData
    }
}
