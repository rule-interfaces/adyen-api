import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountAdjustment: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Relayed.Authorisation.Amount?
        @Named("amountAdjustmentType")
        public var amountAdjustmentType: Adyen.Webhooks.Relayed.Authorisation.AmountAdjustment.AmountAdjustmentType?
        public var basepoints: Int32?
        @Named("fixedAmount")
        public var fixedAmount: Adyen.Webhooks.Relayed.Authorisation.Amount?
        @Named("floorAmount")
        public var floorAmount: Adyen.Webhooks.Relayed.Authorisation.Amount?
        @Named("limitAmount")
        public var limitAmount: Adyen.Webhooks.Relayed.Authorisation.Amount?

        public init(
            amount: Adyen.Webhooks.Relayed.Authorisation.Amount? = nil,
            amountAdjustmentType: Adyen.Webhooks.Relayed.Authorisation.AmountAdjustment.AmountAdjustmentType? = nil,
            basepoints: Int32? = nil,
            fixedAmount: Adyen.Webhooks.Relayed.Authorisation.Amount? = nil,
            floorAmount: Adyen.Webhooks.Relayed.Authorisation.Amount? = nil,
            limitAmount: Adyen.Webhooks.Relayed.Authorisation.Amount? = nil
        ) {
            self.amount = amount
            self.amountAdjustmentType = amountAdjustmentType
            self.basepoints = basepoints
            self.fixedAmount = fixedAmount
            self.floorAmount = floorAmount
            self.limitAmount = limitAmount
        }
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.AmountAdjustment.AmountAdjustmentType {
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

extension Adyen.Webhooks.Relayed.Authorisation.AmountAdjustment {
    public enum AmountAdjustmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmMarkup
        case authHoldReserve
        case exchange
        case forexMarkup
        case other(String)
    }
}
