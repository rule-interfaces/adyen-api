public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashOutTransfer: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Transfers.Amount
        public var id: String
        public var type: Adyen.Transfers.CashOutTransfer.TypeValue

        public init(amount: Adyen.Transfers.Amount, id: String, type: Adyen.Transfers.CashOutTransfer.TypeValue) {
            self.amount = amount
            self.id = id
            self.type = type
        }
    }
}

extension Adyen.Transfers.CashOutTransfer.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cashoutRepayment": .cashoutRepayment
            case "cashoutFee": .cashoutFee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cashoutRepayment: "cashoutRepayment"
        case .cashoutFee: "cashoutFee"
        case .other(let value): value
        }
    }
}

extension Adyen.Transfers.CashOutTransfer {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cashoutRepayment
        case cashoutFee
        case other(String)
    }
}
