import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountAdjustment: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Accounting.Amount?
        @Named("amountAdjustmentType")
        public var amountAdjustmentType: Adyen.Webhooks.Accounting.AmountAdjustment.AmountAdjustmentType?
        public var basepoints: Int32?

        public init(amount: Adyen.Webhooks.Accounting.Amount? = nil, amountAdjustmentType: Adyen.Webhooks.Accounting.AmountAdjustment.AmountAdjustmentType? = nil, basepoints: Int32? = nil) {
            self.amount = amount
            self.amountAdjustmentType = amountAdjustmentType
            self.basepoints = basepoints
        }
    }
}

extension Adyen.Webhooks.Accounting.AmountAdjustment.AmountAdjustmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atmMarkup": .atmMarkup
            case "authHoldReserve": .authHoldReserve
            case "exchange": .exchange
            case "forexMarkup": .forexMarkup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmMarkup: "atmMarkup"
        case .authHoldReserve: "authHoldReserve"
        case .exchange: "exchange"
        case .forexMarkup: "forexMarkup"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.AmountAdjustment {
    public enum AmountAdjustmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmMarkup
        case authHoldReserve
        case exchange
        case forexMarkup
        case other(String)
    }
}
