public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Installments: Hashable, Sendable, JSON.Coded {
        public var value: Int32
        public var extra: Int32?
        public var plan: Adyen.Payment.Installments.Plan?

        public init(value: Int32, extra: Int32? = nil, plan: Adyen.Payment.Installments.Plan? = nil) {
            self.value = value
            self.extra = extra
            self.plan = plan
        }
    }
}

extension Adyen.Payment.Installments.Plan {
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

extension Adyen.Payment.Installments {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
