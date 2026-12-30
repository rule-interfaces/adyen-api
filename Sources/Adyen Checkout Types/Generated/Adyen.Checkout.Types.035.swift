import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstallmentOption: Hashable, Sendable, JSON.Coded {
        @Named("maxValue")
        public var maxValue: Int32?
        public var plans: [Adyen.Checkout.InstallmentOption.Plans]?
        @Named("preselectedValue")
        public var preselectedValue: Int32?
        public var values: [Int32]?

        public init(maxValue: Int32? = nil, plans: [Adyen.Checkout.InstallmentOption.Plans]? = nil, preselectedValue: Int32? = nil, values: [Int32]? = nil) {
            self.maxValue = maxValue
            self.plans = plans
            self.preselectedValue = preselectedValue
            self.values = values
        }
    }
}

extension Adyen.Checkout.InstallmentOption.Plans {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bonus": .bonus
            case "buynow_paylater": .buynowPaylater
            case "interes_refund_prctg": .interesRefundPrctg
            case "interest_bonus": .interestBonus
            case "nointeres_refund_prctg": .nointeresRefundPrctg
            case "nointerest_bonus": .nointerestBonus
            case "refund_prctg": .refundPrctg
            case "regular": .regular
            case "revolving": .revolving
            case "with_interest": .withInterest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bonus: "bonus"
        case .buynowPaylater: "buynow_paylater"
        case .interesRefundPrctg: "interes_refund_prctg"
        case .interestBonus: "interest_bonus"
        case .nointeresRefundPrctg: "nointeres_refund_prctg"
        case .nointerestBonus: "nointerest_bonus"
        case .refundPrctg: "refund_prctg"
        case .regular: "regular"
        case .revolving: "revolving"
        case .withInterest: "with_interest"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.InstallmentOption {
    public enum Plans: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bonus
        case buynowPaylater
        case interesRefundPrctg
        case interestBonus
        case nointeresRefundPrctg
        case nointerestBonus
        case refundPrctg
        case regular
        case revolving
        case withInterest
        case other(String)
    }
}
