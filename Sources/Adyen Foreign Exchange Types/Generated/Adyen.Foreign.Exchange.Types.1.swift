import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Foreign.Exchange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalculateRateRequestItem: Hashable, Sendable, JSON.Coded {
        @Named("exchangeSide")
        public var exchangeSide: Adyen.Foreign.Exchange.CalculateRateRequestItem.ExchangeSide
        @Named("sourceAmount")
        public var sourceAmount: Adyen.Foreign.Exchange.Amount
        @Named("targetCurrency")
        public var targetCurrency: String
        public var type: Adyen.Foreign.Exchange.CalculateRateRequestItem.TypeValue

        public init(
            exchangeSide: Adyen.Foreign.Exchange.CalculateRateRequestItem.ExchangeSide,
            sourceAmount: Adyen.Foreign.Exchange.Amount,
            targetCurrency: String,
            type: Adyen.Foreign.Exchange.CalculateRateRequestItem.TypeValue
        ) {
            self.exchangeSide = exchangeSide
            self.sourceAmount = sourceAmount
            self.targetCurrency = targetCurrency
            self.type = type
        }
    }
}

extension Adyen.Foreign.Exchange.CalculateRateRequestItem.ExchangeSide {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "buy": .buy
            case "sell": .sell
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buy: "buy"
        case .sell: "sell"
        case .other(let value): value
        }
    }
}

extension Adyen.Foreign.Exchange.CalculateRateRequestItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "splitPayment": .splitPayment
            case "balanceConversion": .balanceConversion
            case "transfer": .transfer
            case "splitRefund": .splitRefund
            case "mcpDirect": .mcpDirect
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .splitPayment: "splitPayment"
        case .balanceConversion: "balanceConversion"
        case .transfer: "transfer"
        case .splitRefund: "splitRefund"
        case .mcpDirect: "mcpDirect"
        case .other(let value): value
        }
    }
}

extension Adyen.Foreign.Exchange.CalculateRateRequestItem {
    public enum ExchangeSide: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buy
        case sell
        case other(String)
    }
}

extension Adyen.Foreign.Exchange.CalculateRateRequestItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case splitPayment
        case balanceConversion
        case transfer
        case splitRefund
        case mcpDirect
        case other(String)
    }
}
