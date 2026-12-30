import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxAmountEntry: Hashable, Sendable, JSON.Coded {
        @Named("taxAmount")
        public var taxAmount: Adyen.Checkout.Amount
        public var type: Adyen.Checkout.TaxAmountEntry.TypeValue

        public init(taxAmount: Adyen.Checkout.Amount, type: Adyen.Checkout.TaxAmountEntry.TypeValue) {
            self.taxAmount = taxAmount
            self.type = type
        }
    }
}

extension Adyen.Checkout.TaxAmountEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "brCbs": .brCbs
            case "brIbs": .brIbs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .brCbs: "brCbs"
        case .brIbs: "brIbs"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.TaxAmountEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case brCbs
        case brIbs
        case other(String)
    }
}
