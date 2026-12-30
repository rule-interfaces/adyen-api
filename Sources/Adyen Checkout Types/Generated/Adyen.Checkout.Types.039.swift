public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Checkout.Split.TypeValue
        public var account: String?
        public var amount: Adyen.Checkout.SplitAmount?
        public var description: String?
        public var reference: String?

        public init(type: Adyen.Checkout.Split.TypeValue, account: String? = nil, amount: Adyen.Checkout.SplitAmount? = nil, description: String? = nil, reference: String? = nil) {
            self.type = type
            self.account = account
            self.amount = amount
            self.description = description
            self.reference = reference
        }
    }
}

extension Adyen.Checkout.Split.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AcquiringFees": .acquiringFees
            case "AdyenCommission": .adyenCommission
            case "AdyenFees": .adyenFees
            case "AdyenMarkup": .adyenMarkup
            case "BalanceAccount": .balanceAccount
            case "Commission": .commission
            case "Default": .`default`
            case "Interchange": .interchange
            case "MarketPlace": .marketPlace
            case "PaymentFee": .paymentFee
            case "Remainder": .remainder
            case "SchemeFee": .schemeFee
            case "Surcharge": .surcharge
            case "Tip": .tip
            case "TopUp": .topUp
            case "VAT": .vat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acquiringFees: "AcquiringFees"
        case .adyenCommission: "AdyenCommission"
        case .adyenFees: "AdyenFees"
        case .adyenMarkup: "AdyenMarkup"
        case .balanceAccount: "BalanceAccount"
        case .commission: "Commission"
        case .`default`: "Default"
        case .interchange: "Interchange"
        case .marketPlace: "MarketPlace"
        case .paymentFee: "PaymentFee"
        case .remainder: "Remainder"
        case .schemeFee: "SchemeFee"
        case .surcharge: "Surcharge"
        case .tip: "Tip"
        case .topUp: "TopUp"
        case .vat: "VAT"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.Split {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acquiringFees
        case adyenCommission
        case adyenFees
        case adyenMarkup
        case balanceAccount
        case commission
        case `default`
        case interchange
        case marketPlace
        case paymentFee
        case remainder
        case schemeFee
        case surcharge
        case tip
        case topUp
        case vat
        case other(String)
    }
}
